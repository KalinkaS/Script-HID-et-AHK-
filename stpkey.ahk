; 1. Fermer tous les scripts AutoHotKey
RunWait, taskkill /F /IM AutoHotkey.exe

; 2. Supprimer le fichier log.txt du bureau
FileDelete, %A_Desktop%\log.txt

; 3. Message de confirmation
MsgBox, 64, Keylogger désactivé, ✅ Le keylogger a été stoppé et le fichier supprimé.
