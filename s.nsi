Unicode true
SetCompressor /SOLID lzma
Name "Cod Nadiifiye"
OutFile "/mnt/user-data/outputs/CodNadiifiye-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\CodNadiifiye"
RequestExecutionLevel user
BrandingText "Abu Akram"
!include "MUI2.nsh"
!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define MUI_BGCOLOR "F5F5DC"
!define MUI_TEXTCOLOR "3D211A"
!define MUI_WELCOMEFINISHPAGE_BITMAP "side.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP "head.bmp"
!define MUI_HEADERIMAGE_RIGHT
!define MUI_INSTFILESPAGE_COLORS "3D211A F5F5DC"
!define MUI_FINISHPAGE_RUN "$INSTDIR\CodNadiifiye.exe"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\CodNadiifiye"
Section
 SetOutPath "$INSTDIR"
 File /r "app/*"
 Delete "$INSTDIR\index.html"
 WriteUninstaller "$INSTDIR\uninstall.exe"
 CreateShortcut "$DESKTOP\Cod Nadiifiye.lnk" "$INSTDIR\CodNadiifiye.exe" "" "$INSTDIR\logo2.ico" 0
 CreateShortcut "$SMPROGRAMS\Cod Nadiifiye.lnk" "$INSTDIR\CodNadiifiye.exe" "" "$INSTDIR\logo2.ico" 0
 WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\CodNadiifiye.exe"
 WriteRegStr HKCU "${KEY}" "DisplayName" "Cod Nadiifiye"
 WriteRegStr HKCU "${KEY}" "Publisher" "Abu Akram"
 WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
 System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, i 0, i 0)'
SectionEnd
Section "Uninstall"
 Delete "$DESKTOP\Cod Nadiifiye.lnk"
 Delete "$SMPROGRAMS\Cod Nadiifiye.lnk"
 RMDir /r "$INSTDIR"
 DeleteRegKey HKCU "${KEY}"
SectionEnd
