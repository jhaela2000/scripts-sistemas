# proyecto_funciones.ps1
# Menú de gestión de ficheros con funciones y bucle.

function CreaDir {
    $directorio = Read-Host "Introduce el nombre del directorio que quieres crear"
    New-Item -ItemType Directory -Path $directorio -Force | Out-Null
    Write-Host "Directorio creado`n"
}

function CreaArchivo {
    $archivo = Read-Host "Introduce el nombre del archivo que quieres crear"
    New-Item -ItemType File -Path $archivo -Force | Out-Null
    Write-Host "Fichero creado`n"
}

function ExisteFichero {
    $fichero = Read-Host "Dime qué fichero quieres saber si existe"
    if (Test-Path -Path $fichero -PathType Leaf) {
        Write-Host "El fichero $fichero existe"
    } else {
        Write-Host "El fichero $fichero no existe"
    }
    Write-Host "*************************************************`n"
}

function ListadoArchivos {
    $extension = Read-Host "Introduce la extensión de los ficheros que quieres listar (* para todos)"
    Write-Host "Ficheros con esa extensión:"
    Get-ChildItem -File -Filter "*.$extension" | Select-Object -ExpandProperty Name
    Write-Host "-------------------------------------------`n"
}

function ContarArchivos {
    $total = (Get-ChildItem -File).Count
    Write-Host "El número de archivos en el directorio actual es: $total`n"
}

do {
    Write-Host "1. Crea un directorio"
    Write-Host "2. Crea un archivo de texto"
    Write-Host "3. Comprueba si existe un fichero"
    Write-Host "4. Listado de archivos"
    Write-Host "5. Cuenta el número de archivos"
    Write-Host "----------------------------------------------------"
    Write-Host "6. Salir"
    $opcion = Read-Host "Introduce la opción"

    switch ($opcion) {
        "1" { CreaDir }
        "2" { CreaArchivo }
        "3" { ExisteFichero }
        "4" { ListadoArchivos }
        "5" { ContarArchivos }
        "6" { Write-Host "Hasta luego" }
        default { Write-Host "Opción incorrecta`n" }
    }
} while ($opcion -ne "6")
