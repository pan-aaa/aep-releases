"""Read unauthenticated official public documentation. Save receipts and bounded excerpts only."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
import concurrent.futures,hashlib,json,re,urllib.request,urllib.error,urllib.parse,zlib
from html.parser import HTMLParser
from datetime import datetime,timezone,timedelta

ROOT=Path(__file__).resolve().parent
ALLOWED={'docs.github.com','help.gitee.com','help.aliyun.com','www.aliyun.com','cloud.tencent.com','www.tencentcloud.com','intl.cloud.tencent.com'}
PAGES=[
 ('github-releases','https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases',r'2 GiB|1,000|1000|bandwidth|size'),
 ('github-assets','https://docs.github.com/en/rest/releases/assets?apiVersion=2022-11-28',r'302|redirect|octet-stream|private'),
 ('gitee-release','https://help.gitee.com/repository/release',r'100M|200M|100 M|附件|容量'),
 ('gitee-limits','https://help.gitee.com/repository/usage',r'100M|200M|附件|容量'),
 ('oss-pricing','https://www.aliyun.com/price/detail/oss',r'0\.12|0\.5|0\.01|流出|请求'),
 ('oss-traffic','https://help.aliyun.com/zh/oss/product-overview/traffic-fees',r'流出|公网|0\.5|0\.01'),
 ('oss-requests','https://help.aliyun.com/zh/oss/product-overview/api-operation-calling-fees',r'GET|0\.01|请求'),
 ('oss-getobject','https://help.aliyun.com/zh/oss/developer-reference/getobject',r'Range|206|If-Match|ETag'),
 ('oss-putobject','https://help.aliyun.com/zh/oss/developer-reference/putobject',r'If-Match|5 GB|5GB|原子|覆盖'),
 ('cos-pricing','https://cloud.tencent.com/document/product/436/53482',r'0\.118|0\.12|0\.5|0\.01|外网下行'),
 ('cos-getobject','https://cloud.tencent.com/document/product/436/7753',r'Range|206|If-Match|ETag'),
]

class Text(HTMLParser):
    def __init__(self):super().__init__();self.skip=0;self.parts=[]
    def handle_starttag(self,tag,attrs):
        if tag in {'script','style'}:self.skip+=1
    def handle_endtag(self,tag):
        if tag in {'script','style'}:self.skip=max(0,self.skip-1)
    def handle_data(self,data):
        if not self.skip:self.parts.append(data)

class OfficialRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self,req,fp,code,msg,headers,newurl):
        newurl=urllib.parse.urljoin(req.full_url,newurl)
        if urllib.parse.urlparse(newurl).hostname not in ALLOWED:raise ValueError('Redirect outside official hosts')
        return super().redirect_request(req,fp,code,msg,headers,newurl)

def fetch(item):
    key,url,pattern=item
    record={'id':key,'url':url,'checkedAt':datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds')}
    try:
        opener=urllib.request.build_opener(OfficialRedirect())
        req=urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0','Accept':'text/html','Accept-Encoding':'identity'})
        with opener.open(req,timeout=25) as response:
            raw=response.read(8*1024*1024+1)
            if len(raw)>8*1024*1024:raise ValueError('Document byte bound')
            charset=response.headers.get_content_charset() or 'utf-8'
            encoding=response.headers.get('Content-Encoding','')
            record.update({'httpStatus':response.status,'finalUrl':response.url,'bodySha256':hashlib.sha256(raw).hexdigest(),'bytes':len(raw),'contentEncoding':encoding})
        if encoding=='gzip' or raw.startswith(b'\x1f\x8b'):
            decoder=zlib.decompressobj(31);raw=decoder.decompress(raw,8*1024*1024+1)
            if len(raw)>8*1024*1024 or not decoder.eof:raise ValueError('Decoded document byte bound')
        record['decodedBodySha256']=hashlib.sha256(raw).hexdigest()
        parsed=Text();parsed.feed(raw.decode(charset,'replace'))
        text=re.sub(r'\s+',' ',' '.join(parsed.parts))
        # Small evidence windows; no full webpage copies.
        matches=list(re.finditer(pattern,text,re.I))[:6]
        record['excerpts']=[text[max(0,m.start()-25):min(len(text),m.end()+65)] for m in matches]
        record['hasVisibleText']=bool(text.strip())
        record['title']=re.findall(r'<title[^>]*>(.*?)</title>',raw.decode(charset,'replace'),re.S)[:1]
        record['status']='fetched'
        # Official links for resolving 404/moved docs; no credentials in URLs.
        html=raw.decode(charset,'replace')
        record['relatedLinks']=[link for link in re.findall(r'href=[\"\x27]([^\"\x27]+)',html)
            if re.search(r'release|容量|quota|presign|签名|price|价格|traffic',link,re.I)][:16]
    except Exception as error:
        record.update({'status':'failed','errorType':type(error).__name__,'error':str(error)[:250]})
    return record

if __name__=='__main__':
    destination=ROOT/'OFFICIAL-SOURCE-RECEIPTS.json'
    if destination.exists():raise ValueError('Keep earlier source receipts')
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:records=list(pool.map(fetch,PAGES))
    destination.write_bytes((json.dumps(records,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    for record in records:print(json.dumps(record,ensure_ascii=False))
