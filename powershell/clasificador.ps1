# clasificador.ps1
# Clasifica una nota de 0 a 10 usando if / elseif.

$entrada = Read-Host "Introduce la nota entre 0 y 10"
$nota = 0

if (-not [int]::TryParse($entrada, [ref]$nota)) {
    Write-Host "'$entrada' no es un número entero"
    exit 1
}

if ($nota -ge 0 -and $nota -le 10) {
    if ($nota -lt 5) {
        Write-Host "Tienes un $nota (SUSPENSO)"
    } elseif ($nota -eq 5) {
        Write-Host "Tienes un $nota (SUFICIENTE)"
    } elseif ($nota -eq 6) {
        Write-Host "Tienes un $nota (BIEN)"
    } elseif ($nota -eq 7 -or $nota -eq 8) {
        Write-Host "Tienes un $nota (NOTABLE)"
    } else {
        Write-Host "Tienes un $nota (SOBRESALIENTE)"
    }
} else {
    Write-Host "La nota introducida no está entre 0 y 10: $nota"
}
