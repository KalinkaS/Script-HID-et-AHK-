Sleep, 1000
Send, #r
Sleep, 300
Send, powershell
Send, {Enter}
Sleep, 500
Send, netsh wlan show profiles ^| Out-File $env:USERPROFILE\wifi_list.txt
Send, {Enter}
