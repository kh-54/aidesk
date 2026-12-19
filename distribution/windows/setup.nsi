Unicode true
!define MUI_ICON "..\..\apps\desktop\resources\windows\crossdesk.ico"
!define MUI_UNICON "..\..\apps\desktop\resources\windows\crossdesk.ico"
!include MUI2.nsh
!include x64.nsh
Name "aidesk · desk.16888.work"
OutFile "..\..\dist\aidesk-Windows-x64.exe"
RequestExecutionLevel user
InstallDir "$LOCALAPPDATA\Programs\aidesk"
SetCompressor /SOLID lzma
!define MUI_WELCOMEPAGE_TITLE "安装 aidesk 远程协助"
!define MUI_WELCOMEPAGE_TEXT "为当前用户安装 aidesk 桌面版，连接 desk.16888.work，端口 443。$\r$\n$\r$\n不会安装后台服务、开启自启动或预设访问密码。请仅向信任的人提供临时密码。"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\..\LICENSE"
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\aidesk.exe"
!define MUI_FINISHPAGE_RUN_NOTCHECKED
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "SimpChinese"
Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_OK "需要 64 位 Windows。"
    Abort
  ${EndIf}
  IfFileExists "$INSTDIR\data\config.ini" existing
  IfFileExists "$INSTDIR\*.*" existing
  IfFileExists "$PROGRAMFILES64\aidesk\aidesk.exe" existing
  Return
  existing:
    MessageBox MB_OK "已存在客户端或配置。请在原客户端的设置 → 常规 → 信令服务器中填写 desk.16888.work，端口 443。"
    Abort
FunctionEnd
Section
  SetOutPath "$INSTDIR\data"
  SetOverwrite off
  File "config.ini"
  SetOutPath "$INSTDIR"
  File "..\..\inputs\windows\*.exe"
  File "..\..\inputs\windows\*.dll"
  File "..\..\LICENSE"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\aidesk 远程协助.lnk" "$INSTDIR\aidesk.exe"
  CreateShortcut "$SMPROGRAMS\aidesk 远程协助.lnk" "$INSTDIR\aidesk.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\aidesk16888" "DisplayName" "aidesk · desk.16888.work"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\aidesk16888" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section "Uninstall"
  Delete "$DESKTOP\aidesk 远程协助.lnk"
  Delete "$SMPROGRAMS\aidesk 远程协助.lnk"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\aidesk16888"
  Delete "$INSTDIR\aidesk.exe"
  Delete "$INSTDIR\crossdesk_service.exe"
  Delete "$INSTDIR\crossdesk_session_helper.exe"
  Delete "$INSTDIR\crossdesk_privacy_cursor_helper.exe"
  Delete "$INSTDIR\crossdesk_privacy_window.dll"
  Delete "$INSTDIR\slint_cpp.dll"
  Delete "$INSTDIR\wgc_plugin.dll"
  Delete "$INSTDIR\LICENSE"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
SectionEnd
