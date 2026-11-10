"""Reuse the prior independent audit implementation in this new review directory only."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'sr-routing-release-tools-independent-review-20261111'
source = (PRIOR / 'audit_tools.py').read_text('utf-8')
source = source.replace("CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-20261111'",
                        "CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'")
source = source.replace("FIXED = '264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c'",
                        "FIXED = '516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a'")
source = source.replace("(24, 2504198)", "(35, 2593520)")
start = source.index("    freeze_text = (CANDIDATE / 'freeze_inputs.py').read_text('utf-8')")
end = source.index("    need(inventory() == current, 'Production drift during independent audit')", start)
replacement = '''    import symtable
    final_text = (CANDIDATE / 'finalize_production.py').read_text('utf-8')
    table = symtable.symtable(final_text, str(CANDIDATE / 'finalize_production.py'), 'exec')
    main_table = next(x for x in table.get_children() if x.get_name() == 'main')
    symbol = main_table.lookup('relative')
    need(symbol.is_local() and symbol.is_assigned() and symbol.is_referenced(), 'Finding local scope changed')
    need(not symbol.is_parameter() and not symbol.is_imported() and not symbol.is_global(), 'Finding binding differs')
    main_tree = next(x for x in trees['finalize_production.py'].body if isinstance(x, ast.FunctionDef) and x.name == 'main')
    calls = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id == 'relative')
    stores = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative')
    need(calls == [24] and stores == [53], 'Finding source lines changed')
    need(all(x.lineno >= calls[0] for x in ast.walk(main_tree) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative'), 'Earlier local binding exists')
    save('LOCAL-SCOPE-PROOF.json', {'file': 'finalize_production.py', 'sha256': sha(final_text.encode()),
         'function': 'main', 'symbol': 'relative', 'isLocal': symbol.is_local(), 'isAssigned': symbol.is_assigned(),
         'isReferenced': symbol.is_referenced(), 'isParameter': symbol.is_parameter(), 'isImportedInFunction': symbol.is_imported(),
         'isGlobal': symbol.is_global(), 'callLines': calls, 'localStoreLines': stores,
         'expectedErrorAtCall': 'UnboundLocalError', 'candidateExecuted': False,
         'proofMode': 'AST_and_Python_symbol_table_only'})
'''
source = source[:start] + replacement + source[end:]
with (HERE / 'audit_tools.py').open('x', encoding='utf-8', newline='\n') as output:
    output.write(source)
for name in ['record.py', 'supplement_review.py']:
    source = (PRIOR / name).read_text('utf-8')
    if name == 'supplement_review.py':
        source = source.replace("CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-20261111'",
                                "CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'")
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as output:
        output.write(source)
print('Prepared independent audit sources in new r2 review directory only')
