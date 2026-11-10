"""Read-only verify the explicit payload manifest. Optional externally trusted seal hash.

No directory discovery, writes, evidence generation or runtime validation.
"""
import argparse
import hashlib
import json
import sys
from pathlib import Path

sys.dont_write_bytecode=True
from verify_logging_evidence import HERE, Invalid, checked_root, safe_path, read_bounded, parse_json, FILE_LIMIT

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-seal-sha256',help='SHA256.json digest from trusted handoff')
    args=parser.parse_args()
    try:
        root=checked_root(str(HERE))
        raw=read_bounded(safe_path(root,'SHA256.json'),4*1024*1024)
        digest=hashlib.sha256(raw).hexdigest()
        if args.expected_seal_sha256 and digest!=args.expected_seal_sha256:
            raise Invalid('seal digest differs from trusted handoff')
        seal=parse_json(raw,'seal')
        if seal['version']!=1 or seal['scope']!='explicit_payload_only':
            raise Invalid('unknown seal format')
        count=0
        size=0
        seen=set()
        for item in seal['files']:
            name=item['path']
            if name.casefold() in seen or name=='SHA256.json':
                raise Invalid('duplicate or self-including seal path')
            seen.add(name.casefold())
            data=read_bounded(safe_path(root,name),FILE_LIMIT)
            if len(data)!=item['size_bytes'] or hashlib.sha256(data).hexdigest()!=item['sha256']:
                raise Invalid('payload mismatch: '+name)
            count+=1
            size+=len(data)
        if count!=seal['payload_files'] or size!=seal['payload_bytes']:
            raise Invalid('payload totals mismatch')
        print(json.dumps({'seal':'valid','seal_sha256':digest,'payload_files':count,
            'payload_bytes':size,'scope':'explicit payload only; unlisted additions are not discovered',
            'behavior':'unverified','performance_threshold':'unknown','exit_code':0},ensure_ascii=False,indent=2))
        return 0
    except (Invalid,OSError,KeyError,TypeError) as error:
        print(json.dumps({'seal':'invalid','error':str(error),'exit_code':2},ensure_ascii=False,indent=2))
        return 2

if __name__=='__main__':
    sys.exit(main())
