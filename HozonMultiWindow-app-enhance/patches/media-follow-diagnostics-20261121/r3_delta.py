from pathlib import Path
import ast
P=Path(__file__).resolve().parent
file=P/'candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java'
changes=[(
'            routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null; MAIN.removeCallbacks(OEM_DELIVERY);',
'            routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null; MAIN.removeCallbacks(OEM_DELIVERY);\n            try { RouteChainDiagnostics.lifecycleGap(); } catch(Throwable ignored) { }'),(
'            MAIN.removeCallbacks(OEM_DELIVERY); routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null;',
'            MAIN.removeCallbacks(OEM_DELIVERY); routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null;\n            try { RouteChainDiagnostics.lifecycleGap(); } catch(Throwable ignored) { }'),(
'    public static void onOemSourceChanged(Object controller, Object sink, int id) {\n        synchronized (SourceRuntime.class) {',
'    public static void onOemSourceChanged(Object controller, Object sink, int id) {\n        try {\n        synchronized (SourceRuntime.class) {'),(
'            MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY);\n        }\n    }',
'            MAIN.removeCallbacks(OEM_DELIVERY); MAIN.post(OEM_DELIVERY);\n        }\n        } finally { try { RouteChainDiagnostics.tick(); } catch(Throwable ignored) { } }\n    }')]
s=file.read_text(encoding='utf-8')
for old,new in changes:
    assert s.count(old)==1,old
    s=s.replace(old,new)
file.write_text(s,encoding='utf-8',newline='\n')
e=P/'edit_candidate.py';s=e.read_text(encoding='utf-8');tree=ast.parse(s)
node=next(n for n in tree.body if isinstance(n,ast.Expr) and isinstance(n.value,ast.Call) and isinstance(n.value.func,ast.Name) and n.value.func.id=='edit' and ast.literal_eval(n.value.args[0])=='SourceRuntime.java')
items=ast.literal_eval(node.value.args[1])+changes
lines=s.splitlines(True);lines[node.lineno-1:node.end_lineno]=['edit("SourceRuntime.java",'+repr(items)+')\n']
e.write_text(''.join(lines),encoding='utf-8',newline='\n')
