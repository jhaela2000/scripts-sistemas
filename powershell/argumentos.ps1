# argumentos.ps1
# Muestra información sobre los argumentos recibidos.
# Uso: .\argumentos.ps1 uno dos

Write-Host "Nombre del script: $($MyInvocation.MyCommand.Name)"
Write-Host "Primer argumento: $($args[0])"
Write-Host "Segundo argumento: $($args[1])"
Write-Host "Número de argumentos: $($args.Count)"
Write-Host "Lista de argumentos: $args"

if ($args.Count -le 2) {
    Write-Host "Está bien"
} else {
    Write-Host "Demasiados parámetros"
}
