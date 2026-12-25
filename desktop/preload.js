const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('desk', { install: (name, data) => ipcRenderer.invoke('install', name, data) });
