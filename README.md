# Taller de camas

App para crear paquetes de texturas de camas de Minecraft: eliges una cama, pones una imagen encima, la ves en 3D y descargas el pack listo (`.zip` para Java o `.mcpack` para Bedrock). También puede editar un pack que ya exista.

## Descargar

**[Descargar Taller de camas.exe](https://github.com/andresalitre/beds-texture-pack-creator/releases/latest/download/Taller-de-camas.exe)** (Windows de 64 bits, 8 MB)

Ábrelo con doble clic. No hay que instalar nada ni ejecutar comandos.

- Si aparece «Windows protegió su PC», pulsa **Más información** y luego **Ejecutar de todas formas**. Sale porque el programa no tiene firma digital.
- Si la ventana no abre, instala [WebView2 de Microsoft](https://go.microsoft.com/fwlink/p/?LinkId=2124703). Windows 11 ya lo trae y Windows 10 casi siempre también.

---

Lo que sigue es solo para quien quiera modificar el código.

## Contenido

- `src/app.html`: toda la app (interfaz, vista 3D y generación de packs), versión 1.4.
- `src/bases.png`: texturas base de las camas.
- `build.py`: une `src/`, las fuentes y las texturas en un solo archivo.
- `index.html`: el resultado ya generado. Se abre directamente en el navegador.
- `desktop/`: envoltorio de escritorio con Electron e instalador NSIS, de la versión 1.2.

## Generar `index.html`

Requiere Node.js y Python 3.

```sh
npm install
npm run build
```

## Ejecutable de Windows

`Taller de camas.exe` 1.4 usa un envoltorio nativo escrito en Go con [webview](https://github.com/webview/webview_go). **El código de ese envoltorio (`main.go` y `os_windows.go`) no está en este repositorio**, porque no se conservó. La interfaz que lleva dentro sí es la misma que `index.html`, salvo los comentarios.

La versión de Electron se puede abrir así:

```sh
cp index.html desktop/
cd desktop
npm install
npm start
```
