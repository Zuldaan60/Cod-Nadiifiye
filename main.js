const {app,BrowserWindow,shell,Menu}=require('electron');
app.whenReady().then(()=>{Menu.setApplicationMenu(null);
 const w=new BrowserWindow({width:1200,height:820,minWidth:420,minHeight:520,title:'Cod Nadiifiye',icon:__dirname+'/icon.ico',backgroundColor:'#F5F5DC'});
 w.webContents.setWindowOpenHandler(({url})=>{if(url.startsWith('https://github.com/'))shell.openExternal(url);return{action:'deny'}});
 w.webContents.session.on('will-download',(e,item)=>item.once('done',(ev,state)=>{if(state==='completed')w.webContents.executeJavaScript('celebrate()')}));
 w.loadFile('index.html')});
app.on('window-all-closed',()=>app.quit());
