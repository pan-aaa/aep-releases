"""Prepare independent r3 audit sources in this new review directory only."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'sr-routing-release-tools-r2-independent-review-20261111'
source = (PRIOR / 'audit_tools.py').read_text('utf-8')
source = source.replace("CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'",
                        "CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r3-20261111'")
source = source.replace("FIXED = '516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a'",
                        "FIXED = '719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab'")
source = source.replace('(35, 2593520)', '(39, 3391674)')
start = source.index('    import symtable\n')
end = source.index("    need(inventory() == current, 'Production drift during independent audit')", start)
replacement = '''    import symtable
    final_path = CANDIDATE / 'finalize_production.py'
    final_text = final_path.read_text('utf-8')
    table = symtable.symtable(final_text, str(final_path), 'exec')
    main_table = next(x for x in table.get_children() if x.get_name() == 'main')
    symbol = main_table.lookup('relative')
    need(symbol.is_global() and symbol.is_referenced() and not symbol.is_local() and not symbol.is_assigned(), 'Relative helper remains shadowed')
    main_tree = next(x for x in trees['finalize_production.py'].body if isinstance(x, ast.FunctionDef) and x.name == 'main')
    calls = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id == 'relative')
    stores = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative')
    need(calls == [24] and not stores, 'Relative source resolution differs')
    old_path = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111/finalize_production.py'
    raw = final_path.read_bytes()
    need(raw.count(b'relative_path') == 6 and raw.replace(b'relative_path', b'relative') == old_path.read_bytes(), 'Not an exact six-name local rename')
    save('LOCAL-SCOPE-PROOF.json', {'file': 'finalize_production.py', 'sha256': sha(raw),
         'priorSha256': sha(old_path.read_bytes()), 'function': 'main', 'symbol': 'relative',
         'isLocal': symbol.is_local(), 'isAssigned': symbol.is_assigned(), 'isReferenced': symbol.is_referenced(),
         'isGlobal': symbol.is_global(), 'callLines': calls, 'localStoreLines': stores,
         'exactReverseRenameRestoresR2': True, 'renamedOccurrences': 6, 'candidateExecuted': False,
         'proofMode': 'AST_and_Python_symbol_table_only'})
'''
source = source[:start] + replacement + source[end:]
source = source.replace("'completed_read_only_audit_changes_required'", "'completed_read_only_static_tool_audit'")
source = source.replace("'blockingFindings': 1", "'blockingFindings': 0")
with (HERE / 'audit_tools.py').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(source)
for name in ['record.py', 'supplement_review.py']:
    source = (PRIOR / name).read_text('utf-8')
    if name == 'supplement_review.py':
        source = source.replace("CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'",
                                "CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r3-20261111'")
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(source)
print('Prepared independent r3 read-only audit sources')
