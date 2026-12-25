Unicode true
!include "MUI2.nsh"
Name "Taller de camas"
OutFile "Taller-de-camas-Instalador.exe"
InstallDir "$LOCALAPPDATA\Programs\Taller de camas"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 64
!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define UK "Software\Microsoft\Windows\CurrentVersion\Uninstall\TallerDeCamas"
VIProductVersion "1.2.0.0"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Taller de camas.exe"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"
VIAddVersionKey /LANG=${LANG_SPANISH} "ProductName" "Taller de camas"
VIAddVersionKey /LANG=${LANG_SPANISH} "FileDescription" "Instalador de Taller de camas"
VIAddVersionKey /LANG=${LANG_SPANISH} "FileVersion" "1.2.0"
VIAddVersionKey /LANG=${LANG_SPANISH} "LegalCopyright" ""
Section
  SetOutPath "$INSTDIR"
  ClearErrors
  File /r "dist/win-unpacked/*.*"
  WriteUninstaller "$INSTDIR\Desinstalar.exe"
  CreateShortCut "$DESKTOP\Taller de camas.lnk" "$INSTDIR\Taller de camas.exe"
  CreateShortCut "$SMPROGRAMS\Taller de camas.lnk" "$INSTDIR\Taller de camas.exe"
  WriteRegStr HKCU "${UK}" "DisplayName" "Taller de camas"
  WriteRegStr HKCU "${UK}" "DisplayVersion" "1.2.0"
  WriteRegStr HKCU "${UK}" "DisplayIcon" "$INSTDIR\Taller de camas.exe"
  WriteRegStr HKCU "${UK}" "UninstallString" '"$INSTDIR\Desinstalar.exe"'
  WriteRegDWORD HKCU "${UK}" "NoModify" 1
  WriteRegDWORD HKCU "${UK}" "NoRepair" 1
SectionEnd
Section "Uninstall"
  Delete "$INSTDIR\vulkan-1.dll"
  Delete "$INSTDIR\chrome_100_percent.pak"
  Delete "$INSTDIR\vk_swiftshader.dll"
  Delete "$INSTDIR\LICENSE.electron.txt"
  Delete "$INSTDIR\snapshot_blob.bin"
  Delete "$INSTDIR\LICENSES.chromium.html"
  Delete "$INSTDIR\ffmpeg.dll"
  Delete "$INSTDIR\d3dcompiler_47.dll"
  Delete "$INSTDIR\resources.pak"
  Delete "$INSTDIR\vk_swiftshader_icd.json"
  Delete "$INSTDIR\electron_wer.dll"
  Delete "$INSTDIR\v8_context_snapshot.bin"
  Delete "$INSTDIR\Taller de camas.exe"
  Delete "$INSTDIR\chrome_200_percent.pak"
  Delete "$INSTDIR\icudtl.dat"
  Delete "$INSTDIR\dxcompiler.dll"
  Delete "$INSTDIR\locales\en-US.pak"
  Delete "$INSTDIR\locales\es-419.pak"
  Delete "$INSTDIR\locales\es.pak"
  Delete "$INSTDIR\resources\app.asar"
  Delete "$INSTDIR\resources\app-update.yml"
  RMDir "$INSTDIR\locales"
  RMDir "$INSTDIR\resources"
  Delete "$INSTDIR\Desinstalar.exe"
  RMDir "$INSTDIR"
  Delete "$DESKTOP\Taller de camas.lnk"
  Delete "$SMPROGRAMS\Taller de camas.lnk"
  DeleteRegKey HKCU "${UK}"
SectionEnd
