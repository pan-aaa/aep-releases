// Called only by the original register-profile-validation.mjs finite branch.
import fs from 'node:fs/promises';
import path from 'node:path';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
import {FileBlob,SpreadsheetFile} from '@oai/artifact-tool';
const sha=x=>createHash('sha256').update(x).digest('hex');
const need=(ok,msg)=>{if(!ok)throw Error(msg);};
const read=async p=>JSON.parse(await fs.readFile(p,'utf8'));
export async function stageCollection(requestPath){
  const req=await read(requestPath),raw=await fs.readFile(req.ledger);
  need(req.schemaVersion===1&&sha(raw)===req.beforeSha256,'Exact ledger preimage required');
  const identities={full:['full','com.hozonauto.multiwindow'],'sr-sample':['sr','com.hozonauto.multiwindow.sr-sample'],'music-enhancement':['music','com.hozonauto.multiwindow.music-enhancement']};
  need(identities[req.profile]?.[0]===req.slot&&identities[req.profile][1]===req.enhancementId,'Profile identity mismatch');
  const fixedMusicRevision=req.profile==='music-enhancement'&&req.slot==='music'&&req.enhancementId==='com.hozonauto.multiwindow.music-enhancement'&&req.buildId==='multiwindow-music-revision-1.2.1-20261129-050000';
  const historicalManual={
    'multiwindow-full-stock30814-20261128-071501':['full','full','com.hozonauto.multiwindow'],
    'multiwindow-sr-stock30814-20261128-071500':['sr-sample','sr','com.hozonauto.multiwindow.sr-sample'],
    'multiwindow-music-stock30814-20261128-052605':['music-enhancement','music','com.hozonauto.multiwindow.music-enhancement']
  }[req.buildId];
  const fixedHistorical=!!historicalManual&&[req.profile,req.slot,req.enhancementId].every((v,i)=>v===historicalManual[i]);
  const formalIdentity=({"multiwindow-full-stock30814-20261130-153600": ["full", "full", "com.hozonauto.multiwindow"], "multiwindow-sr-stock30814-20261130-153601": ["sr-sample", "sr", "com.hozonauto.multiwindow.sr-sample"], "multiwindow-music-stock30814-20261130-153602": ["music-enhancement", "music", "com.hozonauto.multiwindow.music-enhancement"]})[req.buildId];
  const fixedF131=req.buildId==='multiwindow-full-05.33.33-20261130-204000000'&&req.profile==='full'&&req.slot==='full'&&req.enhancementId==='com.hozonauto.multiwindow';
  const fixedFormal=fixedF131||(!!formalIdentity&&[req.profile,req.slot,req.enhancementId].every((v,i)=>v===formalIdentity[i]));
  need(new RegExp(`^multiwindow-${req.profile}-\\d{2}\\.\\d{2}\\.\\d{2}-\\d{8}-\\d{9}$`).test(req.buildId)||fixedMusicRevision||fixedHistorical||fixedFormal,'Unsafe build ID');
  need(path.basename(req.work)===req.buildId&&req.artifacts.length===4,'Exact four-file private slot required');
  const candidate=path.join(req.work,'ledger.candidate.footer-height-ready.xlsx'),preimage=path.join(req.work,'ledger.before.xlsx');
  const receipt=path.join(req.work,'LEDGER-CANDIDATE.footer-height-ready.json');
  // A completed candidate is reused as bytes; interrupted exports are never appended twice.
  try{const r=await read(receipt);need(r.buildId===req.buildId&&r.beforeSha256===req.beforeSha256&&sha(await fs.readFile(candidate))===r.afterSha256,'Existing candidate differs');return r;}catch(e){if(e.code!=='ENOENT')throw e;}
  let exported=false;try{await fs.access(candidate);exported=true;}catch(e){if(e.code!=='ENOENT')throw e;}
  const w=await SpreadsheetFile.importXlsx(await FileBlob.load(req.ledger));
  const p=w.worksheets.getItem('产物'),a=w.worksheets.getItem('附件摘要');
  const usedP=p.getUsedRange(),usedA=a.getUsedRange();
  const pv=usedP.values,av=usedA.values;
  const products=pv.map((v,i)=>({v,row:i+1})).filter(x=>x.v[1]===req.buildId);
  const existing=av.map((v,i)=>({v,row:i+1})).filter(x=>x.v[1]===req.buildId);
  need(products.length<=1&&((products.length===0&&existing.length===0)||(products.length===1&&existing.length===4)),'Partial/duplicate existing build registration');
  const oldAuth=w.worksheets.getItem('授权与激活').getUsedRange();
  const auth={values:JSON.stringify(oldAuth.values),formulas:JSON.stringify(oldAuth.formulas)};
  const rows=[],links=[];let footer=null;
  const kinds=f=>f.path.endsWith('.aep.json')?'AEPJSON':path.extname(f.path).slice(1).toUpperCase();
  for(const f of req.artifacts){
    const stat=await fs.lstat(f.path);need(stat.isFile()&&!stat.isSymbolicLink()&&stat.size===f.size,'Verified central file unavailable');
    const base=path.basename(f.path);need(path.basename(path.dirname(f.path))===req.slot,'Central profile directory differs');
    rows.push([req.enhancementRevision,req.buildId,kinds(f),base,f.size,f.sha256,'','','本地在册','本地验包通过']);
  }
  const snapshots=[];
  for(const sheet of w.worksheets.items){const r=sheet.getUsedRange();snapshots.push({name:sheet.name,values:r.values,formulas:r.formulas});}
  if(products.length){
    need(products[0].v[3]===req.enhancementId&&products[0].v[5]===4,'Existing product identity differs');
    for(const f of req.artifacts){const hits=existing.filter(x=>x.v[3]===path.basename(f.path)&&x.v[4]===f.size&&x.v[5]===f.sha256);need(hits.length===1,'Existing attachment differs');links.push({cell:'D'+hits[0].row,path:f.path,uri:pathToFileURL(f.path).href});}
  }else{
    const lastP=Math.max(...pv.map((v,i)=>String(v[1]||'').startsWith('multiwindow-')?i+1:0));
    const lastA=Math.max(...av.map((v,i)=>String(v[1]||'').startsWith('multiwindow-')?i+1:0));
    need(lastP>=7&&lastA>=6,'Expected existing register structure missing');
    footer={before:lastP+1,after:lastP+2};
    if(fixedMusicRevision){
      need(req.beforeSha256==='246aa6aaf199638f87064c259606af375f733e8f6fe0c9b6fa16c5be3eb296e9'&&footer.before===20&&footer.after===21&&pv.length===44,'Exact failed product tail required');
      const prior=snapshots.find(x=>x.name==='产物');
      need(prior&&prior.values.slice(20).every(row=>row.every(v=>v===null||v===''))&&prior.formulas.slice(20).every(row=>row.every(v=>v===null||v==='')),'Padding is not blank');
      // Preserve each old padding cell and style, working backwards to avoid overlap.
      for(let r=44;r>=21;r--)p.getRange('A'+(r+1)+':K'+(r+1)).copyFrom(p.getRange('A'+r+':K'+r),'all');
      p.getRange('A45:K45').format.rowHeight=18.75;
    }
    if(fixedFormal){
      need((fixedF131?pv.length===51:pv.length>=48&&pv.length<=50)&&footer.before===pv.length-24&&footer.after===footer.before+1,'Exact current three-release padding tail required');
      const prior=snapshots.find(x=>x.name==='产物');
      need(prior&&prior.values.slice(footer.after-1).every(row=>row.every(v=>v===null||v===''))&&prior.formulas.slice(footer.after-1).every(row=>row.every(v=>v===null||v==='')),'Current release padding is not blank');
      for(let r=pv.length;r>=footer.after;r--)p.getRange('A'+(r+1)+':K'+(r+1)).copyFrom(p.getRange('A'+r+':K'+r),'all');
      p.getRange('A'+(pv.length+1)+':K'+(pv.length+1)).format.rowHeight=18.75;
    }
    if(fixedHistorical){
      need(pv.length>=45&&pv.length<=47&&footer.before===pv.length-24&&footer.after===footer.before+1,'Exact historical continuation tail required');
      const prior=snapshots.find(x=>x.name==='产物');
      need(prior&&prior.values.slice(footer.after-1).every(row=>row.every(v=>v===null||v===''))&&prior.formulas.slice(footer.after-1).every(row=>row.every(v=>v===null||v==='')),'Historical padding is not blank');
      for(let r=pv.length;r>=footer.after;r--)p.getRange('A'+(r+1)+':K'+(r+1)).copyFrom(p.getRange('A'+r+':K'+r),'all');
      p.getRange('A'+(pv.length+1)+':K'+(pv.length+1)).format.rowHeight=18.75;
    }
    p.getRange(`A${footer.after}:K${footer.after}`).copyFrom(p.getRange(`A${footer.before}:K${footer.before}`),'all');
    p.unmergeCells(`A${footer.before}:K${footer.before}`);p.getRange(`A${footer.before}:K${footer.before}`).clear({applyTo:'all'});p.mergeCells(`A${footer.after}:K${footer.after}`);
    p.tables.getItem('ReleaseRegister').rows.add(null,[[req.enhancementRevision,req.buildId,{full:fixedFormal?'套餐一（色带+三方音源及歌词）':'完整增强＋采集','sr-sample':'SR增强','music-enhancement':'音乐增强'}[req.profile],req.enhancementId,'保留两件',4,'未归档','','','本地验包通过','未验收']]);
    a.tables.getItem('AssetRegister').rows.add(null,rows);
    p.getRange(`F${lastP+1}`).setNumberFormat('0');a.getRange(`E${lastA+1}:E${lastA+4}`).setNumberFormat('#,##0');
    for(let i=0;i<req.artifacts.length;i++)links.push({cell:'D'+(lastA+1+i),path:req.artifacts[i].path,uri:pathToFileURL(req.artifacts[i].path).href});
  }
  const nativeData={...req,links,footer};
  if(!exported){
    if(fixedHistorical||fixedFormal){
      try{await fs.writeFile(preimage,raw,{flag:'wx'});}catch(e){if(e.code!=='EEXIST'||sha(await fs.readFile(preimage))!==req.beforeSha256)throw e;}
    }else need(sha(await fs.readFile(preimage))===req.beforeSha256,'Retained failed transaction preimage differs');
    await fs.writeFile(path.join(req.work,'NATIVE-REQUEST.footer-height-ready.json'),JSON.stringify(nativeData,null,2)+'\n',{flag:'wx'});
    w.recalculate();await(await SpreadsheetFile.exportXlsx(w)).save(candidate);
    await fs.writeFile(path.join(req.work,'ledger.artifact-export.footer-height-ready.xlsx'),await fs.readFile(candidate),{flag:'wx'});
  }else{
    const prior=await read(path.join(req.work,'NATIVE-REQUEST.footer-height-ready.json'));
    need(JSON.stringify(prior)===JSON.stringify(nativeData)&&sha(await fs.readFile(preimage))===req.beforeSha256,'Resume private preimage/target mismatch');
  }
  const native=JSON.parse(execFileSync(req.python,['-X','utf8','-B',req.nativeHelper,path.join(req.work,'NATIVE-REQUEST.footer-height-ready.json')],{encoding:'utf8'}));
  const saved=await SpreadsheetFile.importXlsx(await FileBlob.load(candidate));
  // Preserve every old cell (except the deliberately moved footer), including all formulas.
  for(const sheet of snapshots){
    const target=saved.worksheets.getItem(sheet.name),v=target.getUsedRange().values,f=target.getUsedRange().formulas;
    for(let r=0;r<sheet.values.length;r++){
      const moved=sheet.name==='产物'&&footer&&(r+1===footer.before||((fixedMusicRevision&&r+1>=footer.after&&r+1<=44)||((fixedHistorical||fixedFormal)&&r+1>=footer.after&&r+1<=sheet.values.length)));
      const dest=moved?r+1:r;
      for(let col=0;col<sheet.values[r].length;col++){
        need((v[dest]?.[col]??null)===(sheet.values[r][col]??null),'Existing cell value changed');
        need((f[dest]?.[col]??null)===(sheet.formulas[r]?.[col]??null),'Existing cell formula changed');
      }
    }
  }
  const authAfter=saved.worksheets.getItem('授权与激活').getUsedRange();
  need(auth.values===JSON.stringify(authAfter.values)&&auth.formulas===JSON.stringify(authAfter.formulas),'Authorization cells changed');
  const assets=saved.worksheets.getItem('附件摘要');
  for(let i=0;i<links.length;i++){const r=Number(links[i].cell.slice(1));const value=assets.getRange(`A${r}:J${r}`).values[0];need(value[1]===req.buildId&&value[3]===path.basename(req.artifacts[i].path)&&value[4]===req.artifacts[i].size&&value[5]===req.artifacts[i].sha256,'Saved exact attachment tuple differs');}
  const start=Math.min(...links.map(x=>Number(x.cell.slice(1)))),end=Math.max(...links.map(x=>Number(x.cell.slice(1))));
  const png=await saved.render({sheetName:'附件摘要',range:`C${start}:F${end}`,scale:1,format:'png'});await fs.writeFile(path.join(req.work,'links-preview.png'),new Uint8Array(await png.arrayBuffer()));
  need(sha(await fs.readFile(req.ledger))===req.beforeSha256,'Canonical changed during candidate preparation');
  const result={status:'candidate-only',buildId:req.buildId,beforeSha256:req.beforeSha256,afterSha256:sha(await fs.readFile(candidate)),nativePreserved:native.preserved===true,authorizationUnchanged:true,originalRecordsUnchanged:true,appended:products.length===0,links};
  await fs.writeFile(receipt,JSON.stringify(result,null,2)+'\n',{flag:'wx'});return result;
}
