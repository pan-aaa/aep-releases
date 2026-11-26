// Shared JSON contract; no workbook authoring or business data in this module.
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
export function resolveLedgerPath(locationOverride=process.env.PROFILE_LEDGER_LOCATION){
  const center=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'..');
  const settings=JSON.parse(fs.readFileSync(path.join(center,'设置.json'),'utf8').replace(/^\uFEFF/,''));
  if(settings.schemaVersion!==1)throw Error('Unsupported center settings');
  const location=path.resolve(center,locationOverride||settings.ledgerLocationFile);
  const config=JSON.parse(fs.readFileSync(location,'utf8').replace(/^\uFEFF/,''));
  if(config.schemaVersion!==1||typeof config.ledger!=='string')throw Error('Unsupported ledger location');
  return path.resolve(path.dirname(location),config.ledger);
}
