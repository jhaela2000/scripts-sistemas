# informatica.ps1
# Condiciones combinadas con -or y -and.

# Ciclo (asir, daw, dam)
$ciclo = Read-Host "Introduce el ciclo (asir, daw, dam)"
# Población (mislata, otras...)
$poblacion = Read-Host "Introduce la población"

# Si (ciclo = asir O ciclo = daw) Y (población = mislata)
if (($ciclo -eq "asir" -or $ciclo -eq "daw") -and $poblacion -eq "mislata") {
    Write-Host "Somos los mejores"
} else {
    Write-Host "Paquetes"
}
