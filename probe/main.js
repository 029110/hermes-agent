const {app,BrowserWindow,clipboard,ipcMain}=require('electron');const fs=require('fs');
const mode=process.env.MODE;const out='out-'+mode+'.log';fs.writeFileSync(out,'');
ipcMain.on('log',(e,l)=>fs.appendFileSync(out,l+'\n'));
app.whenReady().then(()=>{clipboard.writeText('PASTED');const w=new BrowserWindow({width:700,height:400,webPreferences:{nodeIntegration:true,contextIsolation:false}});
w.loadFile('page.html',{query:{mode}});w.webContents.on('did-finish-load',()=>{app.focus({steal:true});w.focus();fs.writeFileSync('ready','1')});
setTimeout(()=>{w.webContents.capturePage().then(i=>{fs.writeFileSync('out-'+mode+'.png',i.toPNG());app.quit()})},24000)});
