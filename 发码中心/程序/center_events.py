import json
import secrets
from datetime import datetime
from pathlib import Path


class Events:
    def __init__(self,path=None):
        self.path=path or Path(__file__).with_name('operations.log')
        self.previous=self.path.with_suffix('.log.previous')
        self.dropped=0

    def record(self,event,result,request='',error=None,*,package=None):
        request=request or secrets.token_hex(6)
        line=dict(at=datetime.now().isoformat(timespec='seconds'),version='center-20261215',request=request,
                  event=event,result=result,dropped=self.dropped)
        if error:line['error']=type(error).__name__
        if package:
            line['product']=str(package.get('product',''))[:80]
            line['build']=str(package.get('buildId',''))[:120]
        try:
            if self.path.exists() and self.path.stat().st_size>=262144:self.path.replace(self.previous)
            with self.path.open('a',encoding='utf8') as stream:stream.write(json.dumps(line)+'\n')
            self.dropped=0
        except OSError:self.dropped+=1
        return request

    def export(self,destination):
        self.record('export','requested')
        with destination.open('xb') as stream:
            for path in (self.previous,self.path):
                if path.exists():stream.write(path.read_bytes())
