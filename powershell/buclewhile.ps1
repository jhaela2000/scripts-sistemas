# buclewhile.ps1
# Menú de administración del sistema (versión Windows).

Clear-Host
Write-Host "*****************************"
Write-Host "   FELIZ NAVIDAD SYSADMIN    "
Write-Host "*****************************"
Write-Host "1. Estado de las particiones"
Write-Host "2. Listado de los home de los usuarios ordenado"
Write-Host "3. Número de usuarios del sistema"
Write-Host "4. Reiniciar el sistema"
$opcion = Read-Host "¿Qué quieres ejecutar hoy?"

switch ($opcion) {
    "1" { Get-Volume | Where-Object DriveLetter | Format-Table DriveLetter, FileSystemLabel, Size, SizeRemaining }
    "2" { Get-ChildItem C:\Users -Directory | Sort-Object Name | Select-Object -ExpandProperty FullName }
    "3" { (Get-LocalUser | Where-Object Enabled).Count }
    "4" { Restart-Computer -Confirm }
    default { Write-Host "Opción incorrecta" }
}
