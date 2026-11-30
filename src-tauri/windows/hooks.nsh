; Startup + outlook-web-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Outlook.com" '"$INSTDIR\Outlook.com.exe"'
  WriteRegStr HKCU "Software\Classes\outlook-web-windows" "" "URL:Outlook.com"
  WriteRegStr HKCU "Software\Classes\outlook-web-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\outlook-web-windows\shell\open\command" "" '"$INSTDIR\Outlook.com.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Outlook.com"
  DeleteRegKey HKCU "Software\Classes\outlook-web-windows"
!macroend
