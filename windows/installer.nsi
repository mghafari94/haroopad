; Haroopad per-user Windows installer
Unicode true
!include "MUI2.nsh"
!define APP "Haroopad"
!define VER "0.13.3"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP}"
Name "${APP} ${VER}"
OutFile "out\Haroopad-${VER}-win-x64-setup.exe"
InstallDir "$LOCALAPPDATA\Programs\${APP}"
InstallDirRegKey HKCU "Software\${APP}" "InstallDir"
!define MUI_LICENSEPAGE_BUTTON "Next >"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define MUI_ICON "Haroopad\haroopad.ico"
!define MUI_UNICON "Haroopad\haroopad.ico"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Haroopad.exe"
!insertmacro MUI_PAGE_LICENSE "Haroopad\LICENSE.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "Haroopad" SecMain
  SectionIn RO
  SetOutPath "$INSTDIR"
  File /r "Haroopad\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortCut "$SMPROGRAMS\${APP}.lnk" "$INSTDIR\Haroopad.exe" "" "$INSTDIR\haroopad.ico"
  WriteRegStr HKCU "Software\${APP}" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "${APP}"
  WriteRegStr HKCU "${UNKEY}" "DisplayVersion" "${VER}"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\haroopad.ico"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${UNKEY}" "InstallLocation" "$INSTDIR"
  WriteRegDWORD HKCU "${UNKEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNKEY}" "NoRepair" 1
SectionEnd

Section "Desktop shortcut" SecDesk
  CreateShortCut "$DESKTOP\${APP}.lnk" "$INSTDIR\Haroopad.exe" "" "$INSTDIR\haroopad.ico"
SectionEnd

Section "Add to 'Open with' for .md files" SecMd
  WriteRegStr HKCU "Software\Classes\Haroopad.md" "" "Markdown document"
  WriteRegStr HKCU "Software\Classes\Haroopad.md\DefaultIcon" "" "$INSTDIR\haroopad.ico"
  WriteRegStr HKCU "Software\Classes\Haroopad.md\shell\open\command" "" '"$INSTDIR\Haroopad.exe" "%1"'
  WriteRegStr HKCU "Software\Classes\.md\OpenWithProgids" "Haroopad.md" ""
  WriteRegStr HKCU "Software\Classes\.markdown\OpenWithProgids" "Haroopad.md" ""
SectionEnd

Section "Uninstall"
  Delete "$SMPROGRAMS\${APP}.lnk"
  Delete "$DESKTOP\${APP}.lnk"
  IfFileExists "$INSTDIR\Haroopad.exe" 0 +2
  RMDir /r "$INSTDIR"
  DeleteRegKey HKCU "Software\Classes\Haroopad.md"
  DeleteRegValue HKCU "Software\Classes\.md\OpenWithProgids" "Haroopad.md"
  DeleteRegValue HKCU "Software\Classes\.markdown\OpenWithProgids" "Haroopad.md"
  DeleteRegKey HKCU "${UNKEY}"
  DeleteRegKey HKCU "Software\${APP}"
SectionEnd
