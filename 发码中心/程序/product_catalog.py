"""Public local product definitions and a read-only view of existing release records.

Browsing never loads a private key, activation code, or authorization workbook.
"""
import base64
import hashlib
import json
from pathlib import Path
import re
import struct
from datetime import datetime

CONFIG = Path(__file__).resolve().parent.parent/'产品配置.json'


def sha(path):
    h=hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda:f.read(1024*1024), b''): h.update(block)
    return h.hexdigest()


def read(path):
    def pairs(rows):
        result={}
        for k,v in rows:
            if k in result: raise ValueError('配置/元数据包含重复字段：'+k)
            result[k]=v
        return result
    return json.loads(Path(path).read_text('utf-8-sig'), object_pairs_hook=pairs)


def within(root, text):
    root=Path(root).resolve(); p=(root/Path(text)).resolve()
    if not p.is_relative_to(root): raise ValueError('制品/配置路径越界。')
    return p


def definitions(path=CONFIG):
    data=read(path)
    if data.get('schemaVersion')!=1 or not data.get('revision'): raise ValueError('产品配置版本不支持。')
    software=data['software']; products=data['products']; features=data['features']
    labels=set()
    for key,p in products.items():
        if not re.fullmatch('[a-zA-Z0-9_.-]+',key) or p['softwareId'] not in software: raise ValueError('产品引用无效。')
        label=p['deliveryLabel']
        if not label or re.search(r'[<>:"/\\|?*\x00-\x1f]',label) or label in ('.','..') or label!=label.rstrip(' .'):
            raise ValueError('交付包型名称无效。')
        if label.casefold() in labels: raise ValueError('交付包型名称碰撞，请区分不同身份。')
        labels.add(label.casefold())
        folder=p.get('storageFolder',label)
        if not folder or re.search(r'[<>:"/\\|?*\x00-\x1f]',folder) or folder in ('.','..') or folder!=folder.rstrip(' .'):
            raise ValueError('激活码存储目录无效。')
        selected=set(p['features'])
        for feature in selected:
            if feature not in features: raise ValueError('未知功能：'+feature)
            if not set(features[feature].get('requires',[]))<=selected: raise ValueError('功能依赖未满足。')
            if set(features[feature].get('conflicts',[]))&selected: raise ValueError('组合含互斥功能。')
    def visit(key, stack):
        if key not in features or key in stack: raise ValueError('功能依赖不存在或形成环。')
        for other in features[key].get('requires',[]): visit(other,stack|{key})
        if not set(features[key].get('conflicts',[]))<=set(features): raise ValueError('互斥功能不存在。')
    for key in features: visit(key,set())
    for s in software.values():
        if 'vehicles' in data and s.get('vehicle') not in data['vehicles']:
            raise ValueError('软件缺少已配置的车型，请核对产品配置。')
        seen=set()
        for system in s['systems']:
            if system['version'] in seen: raise ValueError('同软件系统版本重复。')
            seen.add(system['version'])
            if system.get('target') and not re.fullmatch('[0-9a-f]{64}',system.get('stockApkSha256','')):
                raise ValueError('缺少真实底包摘要。')
    return data


def vehicle_check(data, selected, inventory):
    vehicles=data.get('vehicles',{})
    if not vehicles:
        return 'unknown','尚无车型资料，请人工核对。'
    if selected not in vehicles:
        return 'blocked','请先选择车型。'
    history=set()
    for row in inventory['records']:
        if row['state'] not in ('registered','directory-only','conflict'):continue
        if row.get('corrected'):
            history.add(row['corrected']);continue
        for product in data['products'].values():
            if product['enhancementId']==row['enhancementId']:
                history.add(data['software'][product['softwareId']]['vehicle'])
    if history-{selected}:
        names='、'.join(vehicles[key]['label'] for key in sorted(history))
        return 'blocked',f"所选为{vehicles[selected]['label']}，历史授权涉及{names}。请核对 VIN，确认误选后点「清除错发包」。"
    if history:return 'matched','与历史授权车型一致。'
    return 'unknown','暂无可比对的历史车型，请对照车辆资料核对。'


def header(path):
    with Path(path).open('rb') as f:
        pre=f.read(32)
        if len(pre)!=32: raise ValueError('AEP头不完整。')
        fields=struct.unpack('>4sBBBBIIQII',pre)
        if fields[0]!=b'AEP2' or fields[1]!=2 or not 0<fields[5]<=1048576: raise ValueError('不支持的AEP头。')
        raw=f.read(fields[5])
        h=json.loads(raw)
    return h,hashlib.sha256(raw).hexdigest()


class Catalog:
    def __init__(self, config=CONFIG, root=None):
        self.config=Path(config); self.data=definitions(config)
        if root is None:
            from settings import defaults
            root=defaults()['root']
        self.root=Path(root).resolve()
        self.products=self.data['products']; self.software=self.data['software']
        self.selectable_software={key:software for key,software in self.software.items() if software.get('retired') is not True}
        self.configSha=sha(config)

    def system(self, product, version):
        p=self.products[product]; s=self.software[p['softwareId']]
        for system in s['systems']:
            if system['version']==version: return s,system
        raise ValueError('没有该车机版本的兼容记录，不能回落其他版本。')

    def records(self, product, version, include_other=False):
        if product not in self.products: raise ValueError('未知产品。')
        p=self.products[product]; s,system=self.system(product,version)
        if s.get('retired') is True: return []
        if not system.get('target'): return []
        root=(self.root/s['root']).resolve(); result=[]
        for source in s['sources']:
            path=within(root,source['path'])
            if not path.exists(): continue
            value=read(path); kind=source['kind']
            if kind=='accepted': rows=value.get('successfulBuilds',[])
            elif kind=='limited': rows=value.get('physicalClassifications',[])
            elif kind=='experimental':
                # Exact existing public release file, never a new parallel index.
                report_path=within(root,source['aepReport']); report=read(report_path)
                aep=within(root,str(Path(source['aepReport']).parent/report['file']))
                rows=[dict(buildId=value['id'],profile=p['profile'],enhancementId=report['enhancementId'],
                    baseTarget=dict(target=value['target'],stockApkSha256=system['stockApkSha256']),
                    artifacts=[dict(path=str(aep),size=report['filesize'],sha256=report['sha256']),
                        dict(path=str(path),size=path.stat().st_size,sha256=sha(path)),
                        dict(path=str(report_path),size=report_path.stat().st_size,sha256=sha(report_path))])]
            else: raise ValueError('未知制品来源类型。')
            for row in rows:
                base=row.get('baseTarget',{})
                if row.get('profile')!=p['profile'] or row.get('enhancementId')!=p['enhancementId']: continue
                if base.get('target')!=system['target'] or base.get('stockApkSha256')!=system['stockApkSha256']: continue
                if kind!='accepted' and not include_other: continue
                accepted=kind=='accepted' and row.get('accepted') is True
                test_only=(kind=='accepted' and row.get('accepted') is False and row.get('testOnly') is True)
                item=dict(product=product,softwareId=p['softwareId'],version=version,label=p['label'],
                    profile=product,buildId=row['buildId'],enhancementId=p['enhancementId'],
                    baseTarget=base,kind=kind,window='',receivedAt=row.get('successfulAt',''),
                    features=p['features'],collection=p['collection'],scopeNote=p['scopeNote'],
                    signable=False,available=False,source=str(path),reason='',configSha=self.configSha,
                    productRevision=p['revision'],status='',artifacts=row.get('artifacts',[]),
                    accepted=accepted,testOnly=test_only,
                    signingMode='formal' if accepted else ('test' if test_only else 'blocked'))
                item['status']=('测试包：该构建仍未正式验收' if test_only else
                    ('已接收；验证范围见原接收记录' if accepted else
                     (row.get('receptionStatus') or '待发行/未接入：未正式验收，禁止签发') if kind=='accepted' else
                     ('有限接受：离线全量未完成；首按钮问题未修' if kind=='limited' else '实验包：免激活，未正式VIN发行；实车显示未验证')))
                try:
                    artifacts=[dict(a,path=str(within(root,a['path']))) for a in item['artifacts']]
                    item['artifacts']=artifacts
                    if not artifacts or any(not Path(a['path']).is_file() or Path(a['path']).stat().st_size!=a['size'] for a in artifacts):
                        raise ValueError('制品原件缺失或大小已变化。')
                    aep=next(a for a in artifacts if a['path'].endswith('.aep'))
                    report_asset=next(a for a in artifacts if a['path'].endswith('.aep.json'))
                    release_asset=next(a for a in artifacts if a['path'].endswith('.json') and not a['path'].endswith('.aep.json'))
                    for a in (report_asset,release_asset):
                        if sha(a['path'])!=a['sha256']: raise ValueError('发行元数据摘要变化。')
                    report=read(report_asset['path']); release=read(release_asset['path'])
                    capability=release.get('capabilities',{}).get('collection',{})
                    if capability:
                        if type(capability.get('included')) is not bool or type(capability.get('defaultEnabled')) is not bool:
                            raise ValueError('公共采集声明不完整。')
                        item['collection']=('本构建已含公共采集；'+('默认关闭' if not capability['defaultEnabled'] else '默认开启（请核对发行政策）')) if capability['included'] else '本构建声明不含公共采集'
                    h,headsha=header(aep['path'])
                    release_target=system['target']
                    hunter_sr=product=='s-hunter-fresh-sr-r1'
                    if hunter_sr and (p['profile']!=product or p['softwareId']!='neta-s-hunter-fresh-desktop' or
                            p['enhancementId']!='com.hozonauto.multiwindow.s-shootingbrake.sr' or
                            p['activationMode']!='vin' or row.get('releaseTarget')!=product):
                        raise ValueError('猎装SR专版身份或发行目标不一致。')
                    if 'releaseTarget' in row:
                        if ((product!='s-hunter-fresh-r1' and not hunter_sr) or row['releaseTarget']!=p['profile'] or
                            release.get('originalApkSha256')!=system['stockApkSha256'] or
                            release.get('aep')!=report or release.get('sha256')!=report.get('apkSha256')):
                            raise ValueError('猎装发行目标或原包、成品摘要不一致。')
                        release_target=row['releaseTarget']
                    author=hashlib.sha256(base64.b64decode(h['author']['publicKey'],validate=True)).hexdigest()
                    if (h['releaseId']!=row['buildId'] or h['package']!=s['hostPackage'] or
                        h['enhancementId']!=p['enhancementId'] or h['activationMode']!=p['activationMode'] or
                        h['compatibility']['stockApkSha256']!=system['stockApkSha256'] or
                        report['releaseId']!=row['buildId'] or report['sha256']!=aep['sha256'] or
                        report['headerSha256']!=headsha or report['authorKeyFingerprint']!=author or
                        report['enhancementId']!=p['enhancementId'] or report['activationMode']!=h['activationMode'] or
                        release['id']!=row['buildId'] or release['target']!=release_target):
                        raise ValueError('制品身份、底包或发行记录不一致。')
                    item.update(available=True,aep=aep['path'],sha256=aep['sha256'],author=author,
                        activationMode=h['activationMode'],package=h['package'],compatibility=h['compatibility'],
                        vehicleStatus=row.get('vehicleStatus') or ('发行记录：已实车测试（范围见记录）' if release.get('vehicleTested') else '发行记录未标全功能实车通过'),
                        signable=(accepted or test_only) and p['stableIdentity'] and h['activationMode']=='vin')
                    if hunter_sr and not (accepted and row.get('VINIssuanceAdmission') is True):
                        item.update(signable=False,signingMode='blocked',status='待VIN签发准入，禁止签发',
                            admissionReason='猎装 SR 专版使用独立增强 ID，当前尚未获 VIN 签发准入。')
                    elif test_only and item['signable']:
                        item['status']='测试包：可签发测试VIN码；该构建仍未正式验收'
                    elif test_only:
                        item['status']='测试包：该构建仍未正式验收；产品身份或激活方式不满足VIN签发条件'
                except (OSError,ValueError,KeyError,StopIteration,TypeError) as error:
                    item['reason']=str(error) or '发行附件不完整。'
                    item['status']+='；不可交付：'+item['reason']
                result.append(item)
        def received(item):
            try: return datetime.fromisoformat(item['receivedAt']).timestamp()
            except (ValueError,TypeError): return 0
        result.sort(key=received,reverse=True)
        accepted=[r for r in result if r['accepted']]
        for i,r in enumerate(accepted): r['window']=('当前' if i==0 else '上一个' if i==1 else '历史')
        for item in result:
            if item['testOnly']: item['window']='测试'
        return result

    def resolve(self, product, version, build=None, signing=False):
        rows=self.records(product,version,include_other=bool(build))
        if build: rows=[r for r in rows if r['buildId']==build]
        else:
            rows=[r for r in rows if r['accepted']]
            if len(rows)>1 and rows[0]['receivedAt']==rows[1]['receivedAt']:
                raise ValueError('接收顺序相同，请明确选择构建。')
            rows=rows[:1]
        if len(rows)!=1: raise ValueError('没有唯一匹配的已有制品，需要构建/适配；未回落其他版本。')
        item=rows[0]
        if not item['available']: raise ValueError(item['reason'])
        if signing and not item['signable']: raise ValueError('该包未正式VIN发行或身份未稳定，禁止签发。')
        return item

    def delivery_preview(self, product, version, build=None):
        item=self.resolve(product,version,build)
        if sha(item['aep'])!=item['sha256']: raise ValueError('AEP摘要变化，不能交付。')
        return item

    def validate_preview(self, preview):
        current=self.delivery_preview(preview['product'],preview['version'],preview['buildId'])
        if current!=preview: raise ValueError('配置或制品在预览后变化，请重新预览。')
        return current

    def match_features(self, software, version, features):
        selected=set(features)
        for f in selected:
            if f not in self.data['features']: raise ValueError('未知功能。')
            if not set(self.data['features'][f].get('requires',[]))<=selected: raise ValueError('功能依赖未满足。')
            if set(self.data['features'][f].get('conflicts',[]))&selected: raise ValueError('功能互斥。')
        return [k for k,p in self.products.items() if p['softwareId']==software and set(p['features'])==selected
                and any(r['available'] for r in self.records(k,version))]

    def build_request(self, software, version, features):
        # No executable command or private vehicle input is generated.
        return dict(request='需由原构建入口评估，不自动构建',softwareId=software,systemVersion=version,
            configRevision=self.data['revision'],features=sorted(features),
            matchingProducts=self.match_features(software,version,features))


class SelectionState:
    order=('software','version','product','build')
    def __init__(self):
        self.values={k:'' for k in self.order};self.generation=0;self.preview=None

    def invalidate(self):
        self.generation+=1;self.preview=None

    def choose(self, key, value):
        self.values[key]=value
        for lower in self.order[self.order.index(key)+1:]: self.values[lower]=''
        self.invalidate()

    def accept(self, generation, preview):
        if generation!=self.generation: return False
        self.preview=preview
        return True


def describe(item, catalog, technical=False):
    p=catalog.products[item['product']]
    names='、'.join(catalog.data['features'][f]['label'] for f in item['features'] if f!='common')
    lines=[item['label']+' · 车机系统 '+item['version'], '',
        '包含功能：'+names, '采集能力：'+item['collection'], '适用范围：'+item['scopeNote'], '',
        '软件包状态：'+item['window']+' / '+item['status'],item.get('vehicleStatus',''),
        '可取包：'+('是' if item['available'] else '否；'+item.get('reason','附件不完整')),
        '首次授权：'+('测试签发可用（该构建仍未正式验收）' if item.get('testOnly') and item['signable'] else
            ('可预览，确认后才处理' if item['signable'] else '不可签发')), '',
        '所选构建：'+item['buildId'],
        '原应用版本：'+item.get('compatibility',{}).get('stockPackageVersionName','未知'),
        '不同车机系统分别选包；已有授权能否沿用，不代表软件包通用。']
    if item.get('admissionReason'):lines.insert(1,item['admissionReason'])
    if technical: lines+=['', '—— 技术详情 ——',
        '底包：'+item['baseTarget']['target']+' / SHA '+item['baseTarget']['stockApkSha256'],
        '增强身份：'+item['enhancementId'],
        '作者指纹：'+item.get('author','未核对'), 'AEP：'+item.get('aep','不可用'),
        '记录来源：'+item['source'], '交付包型名：'+p['deliveryLabel'],
        '配置修订：'+catalog.data['revision']]
    return '\n'.join(lines)
