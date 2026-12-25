const { app, BrowserWindow, Menu, ipcMain, shell } = require('electron');
const path = require('path'), fs = require('fs/promises');

if (!app.requestSingleInstanceLock()) app.quit();
let win;
app.on('second-instance', () => { if (win) { if (win.isMinimized()) win.restore(); win.focus(); } });

app.whenReady().then(() => {
  Menu.setApplicationMenu(null);
  win = new BrowserWindow({ width: 1280, height: 820, minWidth: 780, minHeight: 600, title: 'Taller de camas', backgroundColor: '#ffffff',
    icon: path.join(__dirname, 'icon.png'),
    webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, sandbox: true, nodeIntegration: false } });
  win.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  win.webContents.on('will-navigate', e => e.preventDefault());
  win.loadFile('index.html');
});
app.on('window-all-closed', () => app.quit());

const minecraft = () => process.platform === 'win32' ? path.join(app.getPath('appData'), '.minecraft')
  : process.platform === 'darwin' ? path.join(app.getPath('appData'), 'minecraft') : path.join(app.getPath('home'), '.minecraft');

ipcMain.handle('install', async (e, name, data) => {
  if (typeof name !== 'string' || !/^[^\\/:*?"<>|]+\.zip$/.test(name) || !(data instanceof ArrayBuffer)) throw new Error('Archivo no válido');
  const root = minecraft();
  try { await fs.access(root); } catch { throw new Error('No encontré Minecraft Java en este equipo. Usa Descargar y copia el archivo a mano.'); }
  const dir = path.join(root, 'resourcepacks');
  await fs.mkdir(dir, { recursive: true });
  for (let i = 1; ; i++) {
    const file = i === 1 ? name : name.replace(/\.zip$/, ` (${i}).zip`);
    try { await fs.writeFile(path.join(dir, file), Buffer.from(data), { flag: 'wx' }); shell.showItemInFolder(path.join(dir, file)); return file; }
    catch (err) { if (err.code !== 'EEXIST') throw err; }
  }
});
