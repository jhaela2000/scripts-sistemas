# buclewhile_funciones.ps1
# Mismo menú que buclewhile.ps1, organizado en funciones.

function Particiones {
    Get-Volume | Where-Object DriveLetter | Format-Table DriveLetter, FileSystemLabel, Size, SizeRemaining
}

function Homes {
    Get-ChildItem C:\Users -Directory | Sort-Object Name | Select-Object -ExpandProperty FullName
}

function Usuarios {
    (Get-LocalUser | Where-Object Enabled).Count
}

function Reiniciar {
    Restart-Computer -Confirm
}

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
    "1" { Particiones }
    "2" { Homes }
    "3" { Usuarios }
    "4" { Reiniciar }
    default { Write-Host "Opción incorrecta" }
}
