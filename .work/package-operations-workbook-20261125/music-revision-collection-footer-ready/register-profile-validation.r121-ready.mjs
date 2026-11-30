import fs from 'node:fs/promises';
import path from 'node:path';
import {createHash} from 'node:crypto';
import {pathToFileURL,fileURLToPath} from 'node:url';
import {execFileSync} from 'node:child_process';
import {FileBlob,SpreadsheetFile} from '@oai/artifact-tool';

if(process.env.PROFILE_LEDGER_MODE==='collect-accepted'){
  if(!process.env.PROFILE_COLLECTION_REQUEST)throw Error('Explicit accepted collection request required');
  const {stageCollection}=await import('./profile-collection-ledger.r121-ready.mjs');
  console.log(JSON.stringify(await stageCollection(process.env.PROFILE_COLLECTION_REQUEST)));
}else{
const {resolveLedgerPath}=await import('../../发码中心/程序/ledger_location.mjs');
const ledger=resolveLedgerPath();
const run='E:/muwindown/.work/profile-validation-20261126';
const sha=b=>createHash('sha256').update(b).digest('hex');
const original=await fs.readFile(ledger),before=sha(original);
const w=await SpreadsheetFile.importXlsx(await FileBlob.load(ledger));
const p=w.worksheets.getItem('产物'),a=w.worksheets.getItem('附件摘要');
if(process.env.PROFILE_LEDGER_MODE==='relocate-m23'){
  const governance='E:/muwindown/.work/workspace-governance',work='E:/muwindown/.work/package-operations-workbook-20261125';
  const read=async file=>JSON.parse(await fs.readFile(file,'utf8'));
  const require=(ok,message)=>{if(!ok)throw Error(message);};
  const batch=await read(`${governance}/M23-FULL-SR-BATCH.json`),dispatch=await read(`${governance}/M23-MAINLINE-DISPATCH.json`);
  require(dispatch.status==='approved-copy-and-ledger-candidate-only'&&dispatch.candidateLedgerAuthorized===true&&dispatch.canonicalLedgerWriteAuthorized===false,'Exact candidate-only approval required');
  require(batch.batch==='M2-full+M3-SR'&&batch.files.length===8&&batch.ledger===ledger&&before===dispatch.expectedLedgerSha256&&before===batch.expectedLedgerSha256,'M23 ledger/batch differs');
  const identities=new Map([['full',['multiwindow-full-05.33.33-20261126-110456882','com.hozonauto.multiwindow']],['sr',['multiwindow-sr-sample-05.33.33-20261125-090920637','com.hozonauto.multiwindow.sr-sample']]]);
  const tx=await read(`${governance}/M23-TRANSACTION.json`),backup=await read(batch.backupReception);
  require(tx.status==='eight-copied-awaiting-ledger-candidate-and-mainline-reception'&&tx.rows.length===8&&tx.sharedLockReleased===true,'Eight verified copies required');
  require(backup.status==='accepted-source-and-latest-three-artifact-backups'&&sha(await fs.readFile(batch.archiveReceipt))===dispatch.expectedArchiveSha256,'Accepted exact backup required');
  const assetRows=a.getRange('A5:J200').values.map((v,i)=>({row:i+5,v})),links=[];
  for(const [slot,[build,id]] of identities){
    const files=batch.files.filter(x=>x.profile===slot);
    require(files.length===4&&files.every(x=>x.buildId===build&&x.enhancementId===id),'Only two exact four-file profiles supported');
    const products=p.getRange('A6:K100').values.filter(v=>v[1]===build);
    require(products.length===1&&products[0][3]===id&&products[0][5]===4,'Product identity/uniqueness differs');
    require(assetRows.filter(x=>x.v[1]===build).length===4,'Attachment build rows differ');
    const received=await read(files[0].originalReception);
    require(received.status.startsWith('accepted-')&&received.buildId===build,'Original reception differs');
    for(const file of files){
      require(path.win32.basename(file.old)===path.win32.basename(file.new)&&path.win32.dirname(file.new)===path.win32.normalize(`E:/muwindown/HozonMultiWindow-app-enhance/out/${slot}`),'Exact central destination differs');
      const matches=assetRows.filter(x=>x.v[1]===build&&x.v[3]===path.win32.basename(file.old)&&x.v[4]===file.bytes&&x.v[5]===file.sha256);
      require(matches.length===1&&String(matches[0].v[6])===String(file.assetId)&&matches[0].v[7]===file.remoteName,'Attachment tuple/remote binding differs');
      const copied=tx.rows.find(x=>x.new===file.new&&x.sha256===file.sha256&&x.bytes===file.bytes);
      require(copied?.destinationVerified===true&&copied.sourceRetained===true,'Copy not verified');
      const stat=await fs.lstat(file.new);require(stat.isFile()&&!stat.isSymbolicLink()&&stat.size===file.bytes,'Target missing/linked/wrong size');
      links.push({cell:`D${matches[0].row}`,buildId:build,path:file.new,uri:pathToFileURL(file.new).href,sha256:file.sha256,bytes:file.bytes});
    }
  }
  require(new Set(links.map(x=>x.cell)).size===8,'Repeated attachment row');
  const names=['包型与流程','产物','附件摘要','授权与激活'],snapshots=new Map();
  for(const name of names){const r=w.worksheets.getItem(name).getUsedRange();snapshots.set(name,{values:JSON.stringify(r.values),formulas:JSON.stringify(r.formulas)});}
  const candidate=`${work}/ledger-m23-full-sr.staged.xlsx`,preimage=`${work}/ledger-before-m23-full-sr.xlsx`;
  const resumeM23=process.env.M23_RESUME_NATIVE_CHECK==='1';
  if(!resumeM23)for(const file of [candidate,preimage,`${governance}/M23-LINK-TARGETS.json`]){try{await fs.access(file);throw Error('Existing checkpoint; inspect before retry');}catch(e){if(e.code!=='ENOENT')throw e;}}
  else require(sha(await fs.readFile(preimage))===before&&JSON.stringify((await read(`${governance}/M23-LINK-TARGETS.json`)).links)===JSON.stringify(links),'Resume preimage/targets differ');
  const ranges=[...identities.values()].map(([build])=>{const rows=links.filter(x=>x.buildId===build).map(x=>Number(x.cell.slice(1)));return `C${Math.min(...rows)}:F${Math.max(...rows)}`;});
  if(!resumeM23){
    for(let i=0;i<ranges.length;i++){const png=await w.render({sheetName:'附件摘要',range:ranges[i],scale:1,format:'png'});await fs.writeFile(`${work}/m23-${i}-links-before.png`,new Uint8Array(await png.arrayBuffer()));}
    await fs.writeFile(`${governance}/M23-LINK-TARGETS.json`,JSON.stringify({batch:batch.batch,beforeSha256:before,links},null,2)+'\n',{flag:'wx'});
    await fs.writeFile(preimage,original,{flag:'wx'});
    w.recalculate();await(await SpreadsheetFile.exportXlsx(w)).save(candidate);
  }
  const python='C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1123-915-0_26.1123.915.0_x64__3k8sg7r9htsxt/dependencies/python/python.exe';
  const native=JSON.parse(execFileSync(python,['-X','utf8','-B',`${governance}/M1-native-links.py`,resumeM23?'verify':'patch','M23'],{encoding:'utf8'}));
  require(native.allValuesAndFormulasUnchanged&&native.cells.length===8&&native.musicFourExistingLinksPreserved===true,'Native eight-link preservation failed');
  const saved=await SpreadsheetFile.importXlsx(await FileBlob.load(candidate));
  for(const [name,before] of snapshots){const r=saved.worksheets.getItem(name).getUsedRange();require(before.values===JSON.stringify(r.values)&&before.formulas===JSON.stringify(r.formulas),'Reopened values/formulas changed');}
  for(let i=0;i<ranges.length;i++){const png=await saved.render({sheetName:'附件摘要',range:ranges[i],scale:1,format:'png'});await fs.writeFile(`${work}/m23-${i}-links-after.png`,new Uint8Array(await png.arrayBuffer()));}
  require(sha(await fs.readFile(ledger))===before,'Canonical ledger changed concurrently');
  const receipt={status:'eight-link-candidate-saved-reopened-native-checked-awaiting-mainline',batch:batch.batch,canonicalLedger:ledger,beforeSha256:before,candidate,candidateSha256:sha(await fs.readFile(candidate)),preimage,allowedChanges:links.map(x=>({sheet:'附件摘要',cell:x.cell,buildId:x.buildId,kind:'native-external-hyperlink',target:x.path})),allValuesAndFormulasUnchanged:true,authorizationAndRemoteFieldsUnchanged:true,musicFourLinksUnchanged:true,canonicalWritten:false,sourceFilesRetained:true,previewRanges:ranges,previews:ranges.map((_,i)=>`${work}/m23-${i}-links-after.png`),nativeCheck:`${governance}/M23-NATIVE-CHECK.json`};
  await fs.writeFile(`${governance}/M23-LEDGER-CANDIDATE.json`,JSON.stringify(receipt,null,2)+'\n',{flag:'wx'});
  console.log(JSON.stringify(receipt));
}else if(process.env.PROFILE_LEDGER_MODE==='relocate'){
  // One approved batch only. Native relationship adapter fills the absent artifact-tool API.
  // Never append product/asset rows or change filename values/formulas during relocation.
  const governance='E:/muwindown/.work/workspace-governance';
  const work='E:/muwindown/.work/package-operations-workbook-20261125';
  const read=async file=>JSON.parse(await fs.readFile(file,'utf8'));
  const require=(ok,message)=>{if(!ok)throw Error(message);};
  const b=await read(`${governance}/M1-MUSIC-BATCH.json`),dispatch=await read(`${governance}/M1-MAINLINE-DISPATCH.json`);
  require(dispatch.ledgerCandidateApproved===true&&dispatch.ledgerCanonicalCommitRequiresMainlineReview===true,'Candidate approval required');
  require(b.batch==='M1-music'&&b.profile==='music'&&b.buildId==='multiwindow-music-enhancement-05.33.33-20261126-091503145'&&b.files.length===4,'Only fixed four-file music batch supported');
  require(b.enhancementId==='com.hozonauto.multiwindow.music-enhancement'&&b.ledger===ledger&&before===b.ledgerBaselineSha256,'Ledger identity/baseline mismatch');
  const received=await read(b.originalReception),backup=await read(b.acceptedBackupReceipt),tx=await read(`${governance}/M1-MUSIC-TRANSACTION.json`);
  require(received.status==='accepted-music-profile-local-end-to-end-validation'&&received.buildId===b.buildId&&received.temporaryConsumersNotYetReleased===false,'Received and released original required');
  require(backup.status==='accepted-source-and-latest-three-artifact-backups'&&backup.artifactIndexSha256===b.archiveReceiptSha256,'Accepted backup required');
  require(sha(await fs.readFile(b.archiveReceipt))===b.archiveReceiptSha256,'Backup receipt differs');
  require(tx.status==='four-copied-awaiting-ledger-candidate-and-mainline-reception'&&tx.rows.length===4&&tx.sharedLockReleased===true,'Copy/readback transaction incomplete');
  const products=p.getRange('A6:K100').values.filter(v=>v[1]===b.buildId);
  require(products.length===1&&products[0][3]===b.enhancementId&&products[0][5]===4,'Existing unique product identity differs');
  const assetRows=a.getRange('A5:J200').values.map((v,i)=>({row:i+5,v})).filter(x=>x.v[1]===b.buildId);
  require(assetRows.length===4,'Four existing asset rows required');
  const links=[];
  for(const file of b.files){
    require(path.win32.basename(file.old)===path.win32.basename(file.new)&&path.win32.dirname(file.new)===path.win32.normalize(dispatch.destination),'Out-of-batch destination');
    const rows=assetRows.filter(x=>x.v[3]===path.win32.basename(file.old)&&x.v[4]===file.bytes&&x.v[5]===file.sha256);
    require(rows.length===1&&String(rows[0].v[6])===String(file.assetId)&&rows[0].v[7]===file.remoteName,'Exact existing attachment/remote binding differs');
    const copied=tx.rows.find(x=>x.new===file.new&&x.sha256===file.sha256&&x.bytes===file.bytes);
    require(copied?.destinationVerified===true&&copied.sourceRetained===true,'Unverified destination');
    const stat=await fs.lstat(file.new);require(stat.isFile()&&!stat.isSymbolicLink()&&stat.size===file.bytes,'Native target missing/linked/wrong size');
    links.push({cell:`D${rows[0].row}`,path:file.new,uri:pathToFileURL(file.new).href,sha256:file.sha256,bytes:file.bytes});
  }
  require(new Set(links.map(x=>x.cell)).size===4,'Repeated attachment row');
  const snapshots=new Map();
  for(const name of ['产物','附件摘要','授权与激活']){
    const range=w.worksheets.getItem(name).getUsedRange();
    snapshots.set(name,{values:JSON.stringify(range.values),formulas:JSON.stringify(range.formulas)});
  }
  const candidate=`${work}/ledger-m1-music.staged.xlsx`,preimage=`${work}/ledger-before-m1-music.xlsx`;
  const resume=process.env.M1_RESUME_LINK_PATCH==='1';
  if(!resume){try{await fs.access(candidate);throw Error('Existing candidate; inspect checkpoint before retry');}catch(e){if(e.code!=='ENOENT')throw e;}}
  const targetData={batch:b.batch,buildId:b.buildId,beforeSha256:before,links};
  if(resume){
    const old=await read(`${governance}/M1-LINK-TARGETS.json`);
    require(old.batch===b.batch&&JSON.stringify(old.links)===JSON.stringify(links),'Resume target rows differ');
    require(sha(await fs.readFile(preimage))===before,'Resume preimage differs');
    await fs.writeFile(`${governance}/M1-LINK-TARGETS.json`,JSON.stringify(targetData,null,2)+'\n');
  }else await fs.writeFile(`${governance}/M1-LINK-TARGETS.json`,JSON.stringify(targetData,null,2)+'\n',{flag:'wx'});
  // A copy of the private workbook stays only in its existing restricted directory.
  if(!resume){
    await fs.writeFile(preimage,original,{flag:'wx'});
    w.recalculate();
    await(await SpreadsheetFile.exportXlsx(w)).save(candidate);
  }
  const python='C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1123-915-0_26.1123.915.0_x64__3k8sg7r9htsxt/dependencies/python/python.exe';
  const native=JSON.parse(execFileSync(python,['-X','utf8','-B',`${governance}/M1-native-links.py`,'patch'],{encoding:'utf8'}));
  require(native.allValuesAndFormulasUnchanged&&native.cells.length===4,'Native preservation failed');
  const saved=await SpreadsheetFile.importXlsx(await FileBlob.load(candidate));
  for(const [name,snapshot] of snapshots){
    const range=saved.worksheets.getItem(name).getUsedRange();
    require(snapshot.values===JSON.stringify(range.values)&&snapshot.formulas===JSON.stringify(range.formulas),'Reopened values/formulas changed');
  }
  const image=await saved.render({sheetName:'附件摘要',range:'C50:F53',scale:1,format:'png'});
  await fs.writeFile(`${work}/m1-music-links-after.png`,new Uint8Array(await image.arrayBuffer()));
  require(sha(await fs.readFile(ledger))===before,'Canonical ledger changed concurrently');
  const receipt={status:'candidate-saved-reopened-native-checked-awaiting-mainline',batch:b.batch,buildId:b.buildId,canonicalLedger:ledger,beforeSha256:before,candidate,candidateSha256:sha(await fs.readFile(candidate)),preimage,allowedChanges:links.map(x=>({sheet:'附件摘要',cell:x.cell,kind:'native-external-hyperlink',target:x.path})),allValuesAndFormulasUnchanged:true,authorizationAndRemoteFieldsUnchanged:true,canonicalWritten:false,sourceFilesRetained:true,productDirectoryLinkAdded:false,preview:`${work}/m1-music-links-after.png`,nativeCheck:`${governance}/M1-MUSIC-NATIVE-CHECK.json`};
  await fs.writeFile(`${governance}/M1-MUSIC-LEDGER-CANDIDATE.json`,JSON.stringify(receipt,null,2)+'\n',{flag:'wx'});
  console.log(JSON.stringify(receipt));
}else if(process.env.PROFILE_LEDGER_MODE!=='stage'){
  console.log(JSON.stringify({beforeSha256:before,products:p.getRange('A6:K19').values,assetsTail:a.getRange('A44:J50').values}));
  const image=await w.render({sheetName:'产物',range:'A15:K19',scale:1,format:'png'});
  await fs.writeFile('profile-products-before.png',new Uint8Array(await image.arrayBuffer()));
}else{
  const auth=JSON.stringify(w.worksheets.getItem('授权与激活').getUsedRange().values);
  const lastP=6+Math.max(...p.getRange('B7:B100').values.map(([v],i)=>String(v||'').startsWith('multiwindow-')?i+1:0));
  const lastA=5+Math.max(...a.getRange('B6:B200').values.map(([v],i)=>String(v||'').startsWith('multiwindow-')?i+1:0));
  const oldP=JSON.stringify(p.getRange(`A7:K${lastP}`).values),oldA=JSON.stringify(a.getRange(`A6:J${lastA}`).values);
  const slots=(process.env.PROFILE_LEDGER_SLOTS||'music,full').split(',');
  const receipts=[];
  for(const slot of slots){
    const r=JSON.parse(await fs.readFile(`${run}/control/${slot}/MAINLINE-FINAL-RECEPTION.json`,'utf8'));
    if(!r.status.startsWith('accepted-')||r.runtimeVerified!==false||r.builtAgain!==false||r.artifacts.length!==4)throw Error('Unaccepted profile result');
    if(p.getRange('B7:B100').values.some(([v])=>v===r.buildId)||a.getRange('B6:B180').values.some(([v])=>v===r.buildId))throw Error('Already registered');
    receipts.push({slot,r});
  }
  // Move the existing footer before extending its established release table.
  const oldFooter=lastP+1,footerRow=oldFooter+receipts.length;
  p.getRange(`A${footerRow}:K${footerRow}`).copyFrom(p.getRange(`A${oldFooter}:K${oldFooter}`),'all');
  p.unmergeCells(`A${oldFooter}:K${oldFooter}`);p.getRange(`A${oldFooter}:K${oldFooter}`).clear({applyTo:'all'});
  p.mergeCells(`A${footerRow}:K${footerRow}`);
  const assetRows=[];
  for(const {slot,r} of receipts){
    const music=slot==='music';
    p.tables.getItem('ReleaseRegister').rows.add(null,[['V2.0.34',r.buildId,music?'音乐增强':'完整增强＋采集',music?'com.hozonauto.multiwindow.music-enhancement':'com.hozonauto.multiwindow','保留两件',4,'未归档','','','本地验包通过','未验收']]);
    for(const f of r.artifacts){
      const name=path.win32.basename(f.path),ext=name.endsWith('.aep.json')?'AEPJSON':path.extname(name).slice(1).toUpperCase();
      assetRows.push(['V2.0.34',r.buildId,ext,name,f.size,f.sha256,'','','本地在册','本地验包通过']);
    }
  }
  a.tables.getItem('AssetRegister').rows.add(null,assetRows);
  p.getRange(`F${lastP+1}:F${lastP+receipts.length}`).setNumberFormat('0');
  a.getRange(`E${lastA+1}:E${lastA+assetRows.length}`).setNumberFormat('#,##0');
  w.recalculate();
  if(auth!==JSON.stringify(w.worksheets.getItem('授权与激活').getUsedRange().values)||oldP!==JSON.stringify(p.getRange(`A7:K${lastP}`).values)||oldA!==JSON.stringify(a.getRange(`A6:J${lastA}`).values))throw Error('Preserved records changed');
  const image=await w.render({sheetName:'产物',range:`A16:K${footerRow}`,scale:1,format:'png'});
  await fs.writeFile('profile-products-after.png',new Uint8Array(await image.arrayBuffer()));
  const assetImage=await w.render({sheetName:'附件摘要',range:`A${lastA+1}:J${lastA+assetRows.length}`,scale:1,format:'png'});
  await fs.writeFile('profile-assets-after.png',new Uint8Array(await assetImage.arrayBuffer()));
  const errors=await w.inspect({kind:'match',searchTerm:'#REF!|#DIV/0!|#VALUE!|#NAME\\?|#NUM!|#NULL!',options:{useRegex:true,maxResults:20},summary:'profile registration errors'});
  await fs.writeFile('PROFILE-ERROR-SCAN.txt',errors.ndjson);
  const tag=slots.join('-'),target=`ledger-profile-${tag}.staged.xlsx`;
  await(await SpreadsheetFile.exportXlsx(w)).save(target);
  const saved=await SpreadsheetFile.importXlsx(await FileBlob.load(target));
  if(auth!==JSON.stringify(saved.worksheets.getItem('授权与激活').getUsedRange().values)||oldP!==JSON.stringify(saved.worksheets.getItem('产物').getRange(`A7:K${lastP}`).values)||oldA!==JSON.stringify(saved.worksheets.getItem('附件摘要').getRange(`A6:J${lastA}`).values))throw Error('Saved records changed');
  if(sha(await fs.readFile(ledger))!==before)throw Error('Workbook changed concurrently');
  try{await fs.writeFile(`ledger-before-profile-${tag}.xlsx`,original,{flag:'wx'});}catch(e){if(e.code!=='EEXIST'||sha(await fs.readFile(`ledger-before-profile-${tag}.xlsx`))!==before)throw e;}
  await fs.writeFile(`PROFILE-${tag.toUpperCase()}-REGISTRATION.json`,JSON.stringify({status:'staged-awaiting-visual-review',beforeSha256:before,staged:target,stagedSha256:sha(await fs.readFile(target)),builds:receipts.map(x=>x.r.buildId),authorizationValuesUnchanged:true,historyRowsUnchanged:true,codesIssued:0},null,2));
  console.log('Profile registration staged; authorization and history preserved.');
}

}
