"""Create an isolated diagnostic-only candidate from exact V221 source inputs."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
BASE = 'target/java/com/hozonauto/netahome/dockcard/media/'
names = ['HistoricalLyricsClient.java', 'OfflineMusicDiagnostics.java']
inputs = {}
for name in names:
    source = R / BASE / name
    raw = source.read_bytes()
    inputs[BASE + name] = hashlib.sha256(raw).hexdigest()
    dest = P / 'before' / BASE / name
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open('xb') as stream:
        stream.write(raw)

def replace(text, before, after):
    assert text.count(before) == 1, before
    return text.replace(before, after, 1)

source = (R / BASE / names[0]).read_text(encoding='utf-8')
source = replace(source, 'match(search, captured, observation)', 'match(search, captured, observation, trace)')
source = replace(source, 'private static long match(String reply, LyricProtocol.Track track, int[] observation)',
    'private static long match(String reply, LyricProtocol.Track track, int[] observation, OfflineMusicDiagnostics.Trace trace)')
source = replace(source, '        observation[12] = songs == null', '        try {\n        observation[12] = songs == null')
source = replace(source, '        return selected;\n    }',
    '        return selected;\n        } finally { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }\n    }')
dest = P / 'candidate' / BASE / names[0]
dest.parent.mkdir(parents=True, exist_ok=True)
with dest.open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(source)

source = (R / BASE / names[1]).read_text(encoding='utf-8')
source = replace(source, 'CARD_OBSERVATION_HANDOFF=45;', 'CARD_OBSERVATION_HANDOFF=45, SEARCH_CANDIDATES=46;')
source = replace(source, '"selected_observation","selected_observation_invalidated","card_observation_handoff"};',
    '"selected_observation","selected_observation_invalidated","card_observation_handoff","search_candidates"};')
anchor = '    /** Fixed-field health rows share the existing bounded writer, and never retain a host. */'
addition = '''    /** One request-local numeric candidate snapshot; content and directory IDs are never accepted. */
    static void searchCandidates(Trace trace,int[] values) {
        try {
            if(trace==null || trace.request<=0 || !SearchCandidateDiagnostics.valid(values)) return;
            enqueue(SEARCH_CANDIDATES,OBSERVED,trace,null,null,new CandidateState(values));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final class CandidateState {
        final int[] values;
        CandidateState(int[] values) { this.values=values.clone(); }
        String fields() { return SearchCandidateDiagnostics.fields(values); }
    }
'''
source = replace(source, anchor, addition + anchor)
anchor = '        if(stage<0 || stage>=STAGES.length || reason<0 || reason>=REASONS.length) return;'
addition = '''        enqueue(stage,reason,trace,detail,search,null);
    }
    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates) {
'''
source = replace(source, anchor, addition + anchor)
source = replace(source, '"v="+(stage>=DESKTOP_OWNER_CREATED?5:search!=null?4:detail==null?2:3)',
    '"v="+(candidates!=null?6:stage>=DESKTOP_OWNER_CREATED?5:search!=null?4:detail==null?2:3)')
source = replace(source, '+(stage<DESKTOP_OWNER_CREATED?"":" desktop_epoch="',
    '+(candidates==null?"":candidates.fields())\n                        +(stage<DESKTOP_OWNER_CREATED || stage> CARD_OBSERVATION_HANDOFF?"":" desktop_epoch="')
dest = P / 'candidate' / BASE / names[1]
with dest.open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(source)
with (P / 'INPUTS.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump({'revision': 'V2.0.21', 'inputs': inputs, 'productionWrites': False}, stream, indent=2)
    stream.write('\n')
print('Prepared isolated Java sources; production unchanged.')
