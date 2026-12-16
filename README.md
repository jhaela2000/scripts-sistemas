# Scripts de administración de sistemas

Colección de scripts de administración realizados en 1.º de ASIR (Proyecto Intermodular).
Cada script está escrito dos veces: en **Bash** para Linux y en **PowerShell** para Windows.

## Ramas

| Rama | Contenido |
|---|---|
| [`linux`](https://github.com/jhaela2000/scripts-sistemas/tree/linux) | Scripts en Bash (`bash/*.sh`) |
| [`powershell`](https://github.com/jhaela2000/scripts-sistemas/tree/powershell) | Scripts en PowerShell (`powershell/*.ps1`) |

## Scripts

| Script | Qué hace | Conceptos |
|---|---|---|
| `argumentos` | Muestra el nombre del script y los argumentos recibidos, y avisa si hay más de dos | Parámetros, condicionales |
| `buclewhile` | Menú de administración: particiones, carpetas personales, número de usuarios y reinicio | Menús, `case` / `switch` |
| `buclewhile_funciones` | El mismo menú, organizado en funciones | Funciones |
| `clasificador` | Clasifica una nota de 0 a 10 (suspenso, suficiente, bien, notable, sobresaliente) | `if` anidados / `elseif` |
| `clasificadorCase` | La misma clasificación usando `case` / `switch` | `case` / `switch`, rangos |
| `informatica` | Comprueba ciclo formativo y población con condiciones combinadas | Operadores lógicos |
| `proyecto_funciones` | Menú para crear carpetas y ficheros, comprobar si existen, listarlos y contarlos | Bucles, funciones, ficheros |

## Cómo ejecutarlos

**Linux (Bash)**
```bash
chmod +x bash/argumentos.sh
./bash/argumentos.sh uno dos
```

**Windows (PowerShell)**
```powershell
powershell -ExecutionPolicy Bypass -File .\powershell\argumentos.ps1 uno dos
```

> Los scripts que reinician el equipo o consultan los usuarios del sistema pueden necesitar permisos de administrador.

## Equivalencias Bash ↔ PowerShell

| Tarea | Bash | PowerShell |
|---|---|---|
| Mostrar texto | `echo` | `Write-Host` |
| Leer del teclado | `read -p` | `Read-Host` |
| Argumentos | `$1`, `$#`, `$@` | `$args[0]`, `$args.Count`, `$args` |
| Espacio en disco | `df -h` | `Get-Volume` |
| Crear carpeta | `mkdir -p` | `New-Item -ItemType Directory` |
| Crear fichero | `touch` | `New-Item -ItemType File` |
| ¿Existe el fichero? | `[ -f fichero ]` | `Test-Path -PathType Leaf` |
| Reiniciar | `reboot` | `Restart-Computer` |
