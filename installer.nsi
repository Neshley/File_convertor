!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "Sections.nsh"

; --- 1. CONFIGURATION ---
!define APP_NAME        "Nexus Converter"
!define APP_VERSION     "1.0.0"
!define APP_PUBLISHER   "Neshley Engineering"
!define APP_EXE         "NexusConverter.exe"
!define APP_URL         "https://github.com/Neshley/File-convertor"
!define SOURCE_DIR      "Nexus Converter\dist\NexusConverter"
!define ASSET_DIR       "C:\Users\Pc\Desktop\B\Create\PYTHON PROJECTS\File-convertor\assets"

; --- 2. METADATA (Warnings Fixed) ---
VIProductVersion "1.0.0.0"
VIAddVersionKey "ProductName" "${APP_NAME}"
VIAddVersionKey "CompanyName" "${APP_PUBLISHER}"
VIAddVersionKey "FileDescription" "${APP_NAME} Installer"
VIAddVersionKey "FileVersion" "${APP_VERSION}"
VIAddVersionKey "LegalCopyright" "© 2026 Neshley Engineering"

; --- 3. UI AESTHETICS ---
!define MUI_ICON "${ASSET_DIR}\icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "${ASSET_DIR}\side.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP "${ASSET_DIR}\header.bmp"
!define MUI_FINISHPAGE_RUN "$INSTDIR\${APP_EXE}"
!define MUI_FINISHPAGE_LINK "Visit Nexus Converter on GitHub"
!define MUI_FINISHPAGE_LINK_LOCATION "${APP_URL}"

Name "${APP_NAME} ${APP_VERSION}"
OutFile "NexusConverter_Setup.exe"
InstallDir "$PROGRAMFILES64\${APP_NAME}"
RequestExecutionLevel admin

; --- 4. PAGES ---
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "${ASSET_DIR}\license.rtf"
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_DIRECTORY
Page custom SetModePage
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

; --- 5. LOGIC FUNCTIONS ---
Function SetModePage
    MessageBox MB_YESNO "Enable Advanced Mode for this installation?" IDYES +2
    StrCpy $0 "0"
    StrCpy $0 "1"
FunctionEnd

; --- 6. INSTALLATION SECTIONS ---
Section "Main Application (Required)" SEC01
    SectionIn RO ; Read-Only: Cannot be unchecked
    SetOutPath "$INSTDIR"
    File /r "${SOURCE_DIR}\*.*"
    
    ; Register "Open With" Context Menu
    WriteRegStr HKCR "*\shell\NexusConverter" "" "Open with Nexus Converter"
    WriteRegStr HKCR "*\shell\NexusConverter\command" "" '"$INSTDIR\${APP_EXE}" "%1"'
    
    ; Add/Remove Programs Registry
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_NAME}" "DisplayName" "${APP_NAME}"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_NAME}" "UninstallString" "$INSTDIR\uninstall.exe"
    
    WriteUninstaller "$INSTDIR\uninstall.exe"
SectionEnd

Section "Desktop Shortcut" SEC02
    CreateShortCut "$DESKTOP\${APP_NAME}.lnk" "$INSTDIR\${APP_EXE}"
SectionEnd

Section "Start Menu Shortcut" SEC03
    CreateDirectory "$SMPROGRAMS\${APP_NAME}"
    CreateShortCut "$SMPROGRAMS\${APP_NAME}\${APP_NAME}.lnk" "$INSTDIR\${APP_EXE}"
    CreateShortCut "$SMPROGRAMS\${APP_NAME}\Uninstall.lnk" "$INSTDIR\uninstall.exe"
SectionEnd

; --- 7. UNINSTALLATION ---
Section "Uninstall"
    DeleteRegKey HKCR "*\shell\NexusConverter"
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_NAME}"
    Delete "$INSTDIR\uninstall.exe"
    Delete "$DESKTOP\${APP_NAME}.lnk"
    RMDir /r "$SMPROGRAMS\${APP_NAME}"
    RMDir /r "$INSTDIR"
SectionEnd