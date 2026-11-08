"""Bounded declaration extraction from the local v27 metadata, no native scan.

Record-layout hypotheses are validated against every table record; output is
limited to lamp/ADAS declarations. No runtime type-index layout is inferred.
"""
from pathlib import Path
import json
import re
import struct

ROOT = Path(__file__).resolve().parent
SOURCE = Path(r'E:\muwindown\HozonMultiWindow-app-enhance\target\decoded\assets\bin\Data\Managed\Metadata\global-metadata.dat')


def main():
    b = SOURCE.read_bytes()
    assert struct.unpack_from('<II', b) == (0xFAB11BAF, 27)
    h = [struct.unpack_from('<II', b, 8 + 8 * i) for i in range(31)]
    so, sn = h[2]
    to, tn = h[19]
    mo, mn = h[5]
    fo, fn = h[11]
    assert tn % 88 == mn % 32 == fn % 12 == 0

    def ss(i):
        assert 0 <= i < sn
        return b[so + i:b.index(b'\0', so + i, so + sn)].decode('utf8')

    selected, methods_seen, fields_seen = [], set(), set()
    for i in range(tn // 88):
        offset = to + 88 * i
        r = struct.unpack_from('<16i8H2I', b, offset)
        name, namespace = ss(r[0]), ss(r[1])
        fs, ms, mc, fc = r[8], r[9], r[16], r[18]
        assert r[25] >> 24 == 2
        assert (fs >= 0 or fc == 0) and fs + fc <= fn // 12
        assert (ms >= 0 or mc == 0) and ms + mc <= mn // 32
        methods, fields = [], []
        for j in range(ms, ms + mc):
            m = struct.unpack_from('<5iI4H', b, mo + 32 * j)
            assert m[1] == i and m[5] >> 24 == 6 and j not in methods_seen
            methods_seen.add(j)
            methods.append({'index': j, 'offset': mo + 32 * j, 'name': ss(m[0]), 'token': hex(m[5]), 'parameterCount': m[9], 'returnTypeIndex': m[2]})
        for j in range(fs, fs + fc):
            f = struct.unpack_from('<iiI', b, fo + 12 * j)
            assert f[2] >> 24 == 4 and j not in fields_seen
            fields_seen.add(j)
            fields.append({'index': j, 'offset': fo + 12 * j, 'name': ss(f[0]), 'typeIndex': f[1], 'token': hex(f[2])})
        if re.search(r'^(FlowLight|Light_|LightType|AnimType|CarLightStatus|SP_Pilot|SP_NNP|Display_Pilot|Display_NNP|CarLight|VehicleLight|OwnVehicle|DN_ADAS_Pilot|TurnLightArg)', name) or any(x['name'] in ['PilotState', 'TurnLightStatus', 'FrontLampStatus', 'HazardLight', '_TurnLight_Left', '_TurnLight_Right', '_Hazard'] for x in fields + methods):
            selected.append({'index': i, 'name': name, 'namespace': namespace, 'offset': offset, 'token': hex(r[25]), 'byvalTypeIndex': r[2], 'parentTypeIndex': r[4], 'fieldStart': fs, 'methodStart': ms, 'fields': fields, 'methods': methods})
    assert len(methods_seen) == mn // 32 and len(fields_seen) == fn // 12
    result = {'source': str(SOURCE), 'scope': 'metadata declaration ownership only; no native method bodies, runtime instances or execution. Tokens are scoped per assembly.', 'formatValidation': {'typeCount': tn // 88, 'methodCount': mn // 32, 'fieldCount': fn // 12, 'allTokenKindsNamesRangesAndMethodDeclaringTypes': True, 'allMethodFieldRecordsOwnedExactlyOnce': True}, 'types': selected}
    (ROOT / 'metadata-types.json').write_text(json.dumps(result, indent=2), encoding='utf8')
    print(json.dumps(result['formatValidation']), 'selectedTypes', len(selected))


if __name__ == '__main__':
    main()
