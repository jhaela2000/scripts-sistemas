# clasificadorCase.ps1
# Clasifica una nota de 0 a 10 usando switch.

$entrada = Read-Host "Introduce la nota (0-10)"
$nota = 0

if (-not [int]::TryParse($entrada, [ref]$nota) -or $nota -lt 0 -or $nota -gt 10) {
    Write-Host "La nota indicada no es correcta: $entrada"
    exit 1
}

switch ($nota) {
    { $_ -le 4 }        { Write-Host "Suspenso"; break }
    5                   { Write-Host "Suficiente"; break }
    6                   { Write-Host "Bien"; break }
    { $_ -in 7, 8 }     { Write-Host "Notable"; break }
    default             { Write-Host "Sobresaliente" }
}
