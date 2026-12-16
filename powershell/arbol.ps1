function Show-ArbolNavidad {
    param (
        [int]$Altura = 12,
        [switch]$Animado,
        [int]$Iteraciones = 15
    )

    $luces = @("Red", "Yellow", "Cyan", "Magenta", "White")
    $pasos = if ($Animado) { $Iteraciones } else { 1 }

    for ($k = 0; $k -lt $pasos; $k++) {
        Clear-Host
        Write-Host ""

        # Estrella
        Write-Host (" " * ($Altura + 1)) -NoNewline
        Write-Host "*" -ForegroundColor Yellow

        # Copa
        for ($i = 0; $i -lt $Altura; $i++) {
            $espacios = " " * ($Altura - $i)
            Write-Host $espacios -NoNewline

            $ancho = ($i * 2) + 1
            for ($j = 0; $j -lt $ancho; $j++) {
                if ($Animado -and (Get-Random -Minimum 0 -Maximum 6) -eq 0) {
                    $color = Get-Random -InputObject $luces
                    Write-Host "o" -ForegroundColor $color -NoNewline
                }
                elseif (-not $Animado -and ($j % 4 -eq 0) -and ($i -gt 1)) {
                    Write-Host "o" -ForegroundColor ($luces[$j % $luces.Count]) -NoNewline
                }
                else {
                    Write-Host "^" -ForegroundColor Green -NoNewline
                }
            }
            Write-Host ""
        }

        # Tronco
        $altoTronco = [Math]::Max(2, [Math]::Floor($Altura / 5))
        $anchoTronco = if ($Altura -ge 10) { 3 } else { 1 }
        $espaciosTronco = " " * ($Altura - [Math]::Floor($anchoTronco / 2))

        for ($t = 0; $t -lt $altoTronco; $t++) {
            Write-Host ($espaciosTronco + ("#" * $anchoTronco)) -ForegroundColor DarkYellow
        }

        Write-Host ""
        Write-Host ((" " * [Math]::Max(0, $Altura - 6)) + "¡Feliz Navidad!") -ForegroundColor Cyan

        if ($Animado -and $k -lt ($pasos - 1)) {
            Start-Sleep -Milliseconds 350
        }
    }
}

# Árbol estático
Show-ArbolNavidad -Altura 12

# Árbol animado (descomenta para probar)
# Show-ArbolNavidad -Altura 14 -Animado -Iteraciones 20