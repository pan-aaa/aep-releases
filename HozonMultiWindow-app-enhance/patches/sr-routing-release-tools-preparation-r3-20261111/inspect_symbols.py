"""Static symbol-table inventory; never execute a producer module or entry function."""
import argparse
import ast
import builtins
import hashlib
import json
import symtable
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PRIOR = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'
IMPLICIT_GLOBALS = {'__file__', '__name__', '__doc__', '__package__', '__spec__', '__builtins__'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inspect_source(source, filename, injected=()):
    tree = ast.parse(source, filename=filename)
    table = symtable.symtable(source, filename, 'exec')
    module_symbols = {s.get_name(): s for s in table.get_symbols()}
    imports = {name for name, s in module_symbols.items() if s.is_imported()}
    defined = {name for name, s in module_symbols.items() if s.is_imported() or s.is_assigned() or s.is_namespace()}
    known = defined | set(dir(builtins)) | IMPLICIT_GLOBALS | set(injected)
    scope_rows, collisions, unresolved = [], [], []

    def visit(scope, prefix):
        name = prefix + '/' + scope.get_name()
        symbols = []
        for symbol in sorted(scope.get_symbols(), key=lambda item: item.get_name()):
            symbol_name = symbol.get_name()
            row = {'name': symbol_name, 'local': symbol.is_local(), 'global': symbol.is_global(),
                   'free': symbol.is_free(), 'imported': symbol.is_imported(),
                   'assigned': symbol.is_assigned(), 'parameter': symbol.is_parameter(),
                   'referenced': symbol.is_referenced()}
            symbols.append(row)
            if scope is not table and symbol_name in imports and symbol.is_local() and (symbol.is_assigned() or symbol.is_parameter()):
                collisions.append({'scope': name, 'line': scope.get_lineno(), 'name': symbol_name,
                                   'referenced': symbol.is_referenced()})
            if symbol.is_global() and symbol.is_referenced() and symbol_name not in known:
                unresolved.append({'scope': name, 'name': symbol_name})
        scope_rows.append({'scope': name, 'line': scope.get_lineno(), 'type': scope.get_type(), 'symbols': symbols})
        for child in scope.get_children():
            visit(child, name)

    visit(table, '')
    import_rows = []
    for node in ast.walk(tree):
        if isinstance(node, ast.ImportFrom):
            import_rows.append({'line': node.lineno, 'module': node.module,
                                'names': [{'providerName': x.name, 'boundName': x.asname or x.name} for x in node.names]})
        elif isinstance(node, ast.Import):
            import_rows.append({'line': node.lineno, 'module': None,
                                'names': [{'providerName': x.name, 'boundName': x.asname or x.name.split('.')[0]} for x in node.names]})
    return {'imports': import_rows, 'scopeCount': len(scope_rows), 'scopes': scope_rows,
            'moduleImportLocalCollisions': collisions, 'unresolvedGlobalReferences': unresolved}


def finalize_trace(path):
    source = path.read_text(encoding='utf-8')
    tree = ast.parse(source, filename=str(path))
    main = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'main')
    table = symtable.symtable(source, str(path), 'exec')
    main_scope = next(n for n in table.get_children() if n.get_name() == 'main')
    symbol = main_scope.lookup('relative')
    calls = [n.lineno for n in ast.walk(main) if isinstance(n, ast.Call)
             and isinstance(n.func, ast.Name) and n.func.id == 'relative']
    stores = [n.lineno for n in ast.walk(main) if isinstance(n, ast.Name)
              and isinstance(n.ctx, ast.Store) and n.id == 'relative']
    before_write = []
    for statement in main.body:
        if any(isinstance(n, ast.Call) and isinstance(n.func, ast.Attribute) and n.func.attr == 'write_text'
               for n in ast.walk(statement)):
            break
        before_write.extend(sorted({n.func.id for n in ast.walk(statement)
                                    if isinstance(n, ast.Call) and isinstance(n.func, ast.Name)}))
    return {'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(path),
            'relative': {'local': symbol.is_local(), 'global': symbol.is_global(),
                         'assigned': symbol.is_assigned(), 'referenced': symbol.is_referenced(),
                         'callLines': calls, 'storeLines': stores},
            'topLevelCallNamesBeforePlanWrite': before_write,
            'functionExecuted': False}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report')
    args = parser.parse_args()
    files = [p for p in sorted(HERE.rglob('*.py')) if p.relative_to(HERE).parts[0] not in {'inputs', 'execution'}]
    rows = {}
    for path in files:
        result = inspect_source(path.read_text(encoding='utf-8'), str(path))
        result['sha256'] = sha(path)
        rows[path.relative_to(HERE).as_posix()] = result
    # Rendering is the existing read-only text adapter; it performs no combined verification.
    from verify_combined import render_source
    rendered = render_source()
    wrapper = ast.parse((HERE / 'verify_combined.py').read_text(encoding='utf-8'))
    namespace = next(node.value for node in ast.walk(wrapper) if isinstance(node, ast.Assign)
                     and any(isinstance(t, ast.Name) and t.id == 'namespace' for t in node.targets))
    injected = sorted(keyword.arg for keyword in namespace.keywords)
    adapter = inspect_source(rendered, 'rendered-combined-adapter', injected)
    adapter['sha256'] = hashlib.sha256(rendered.encode('utf-8')).hexdigest()
    adapter['explicitInjectedNamespaceNames'] = injected
    provider_paths = {path.stem: path for path in files}
    for name in ('release_contract', 'reverify_release', 'snapshot_log_methods', 'regenerate_logging', 'smali_static_checks'):
        provider_paths[name] = ROOT / 'scripts' / (name + '.py')
    providers = {}
    for name, path in provider_paths.items():
        symbols = symtable.symtable(path.read_text(encoding='utf-8'), str(path), 'exec')
        providers[name] = {symbol.get_name() for symbol in symbols.get_symbols()
                           if symbol.is_imported() or symbol.is_assigned() or symbol.is_namespace()}
    missing = []
    for name, row in {**rows, 'rendered-adapter': adapter}.items():
        for item in row['imports']:
            if item['module'] in providers:
                missing.extend({'file': name, 'line': item['line'], 'provider': item['module'], 'name': n['providerName']}
                               for n in item['names'] if n['providerName'] not in providers[item['module']])
    prior_trace = finalize_trace(PRIOR / 'finalize_production.py')
    current_trace = finalize_trace(HERE / 'finalize_production.py')
    collisions = [{'file': name, **item} for name, row in rows.items() for item in row['moduleImportLocalCollisions']]
    unresolved = [{'file': name, **item} for name, row in rows.items() for item in row['unresolvedGlobalReferences']]
    collisions += [{'file': 'rendered-adapter', **item} for item in adapter['moduleImportLocalCollisions']]
    unresolved += [{'file': 'rendered-adapter', **item} for item in adapter['unresolvedGlobalReferences']]
    report = {'status': 'static-symbol-inventory', 'files': rows, 'renderedAdapter': adapter,
              'knownProviderMissing': missing,
              'providerSources': {name: {'path': str(path), 'sha256': sha(path)} for name, path in provider_paths.items()},
              'importLocalCollisions': collisions,
              'unresolvedGlobalReferences': unresolved, 'finalizePriorTrace': prior_trace,
              'finalizeCurrentTrace': current_trace, 'producerEntryExecuted': False,
              'unitTestsRun': False, 'limitations': 'Static symbol/scope inventory; not general path-complete definite assignment or runtime verification.'}
    if args.report:
        destination = HERE / args.report
        if not destination.resolve().is_relative_to(HERE.resolve()):
            raise ValueError('Report escaped candidate root')
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('x', encoding='utf-8') as stream:
            json.dump(report, stream, ensure_ascii=False, indent=2)
            stream.write('\n')
    print(json.dumps({'files': len(rows), 'scopes': sum(x['scopeCount'] for x in rows.values()) + adapter['scopeCount'],
                      'importLocalCollisions': collisions, 'unresolvedGlobalReferences': unresolved,
                      'knownProviderMissing': missing, 'providerSourceCount': len(provider_paths),
                      'priorRelative': prior_trace['relative'],
                      'currentRelative': current_trace['relative'], 'producerEntryExecuted': False}))
    if collisions or unresolved or missing or not current_trace['relative']['global'] or current_trace['relative']['local']:
        raise ValueError('Static symbol inventory requires review')


if __name__ == '__main__':
    main()
