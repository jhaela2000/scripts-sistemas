#!/bin/bash
opcion=0
creaDir(){
        read -p "introduce el nombre del directorio que quieres crear:" directorio
        mkdir -p $directorio
        echo "directorio creado"
        echo ""
}

creaArchivo(){
        read -p "introduce el nombre del archivo que quieres crear:" archivo
        touch $archivo
        echo "fichero creado"
        echo ""
}

existeFichero(){
        read -p "dime que fichero quieres saber si existe:" fichero
        if [ -f $fichero ]; then
                echo "el fichero $fichero existe"
        else
                echo "el fichero $fichero no existe"
        fi
        echo "*************************************************"
        echo ""
}

listadoArchivos(){
        read -p "introduce la extensión de los ficheros que quieres listar (* para todos):" extension
        echo "ficheros con esa extensión:"
        ls *.$extension
        echo "-------------------------------------------"
        echo ""
}

contarArchivos(){
        echo "el número de archivos en el directorio actual es:"
        ls -l |wc -l
        echo ""
}


while  [ "$opcion"!=6 ]; do
        echo "1. Crea un directorio en la carpeta de pruebas"
        echo "2. Crea un archivo de texto"
        echo "3. Comprueba si existe un fichero"
        echo "4. Listado de archivos"
        echo "5. Cuenta en número de archivos"
        echo "----------------------------------------------------"
        echo "6. Salir"
        read -p "Introduce la opción: " opcion
        case  $opcion  in
                1) creaDir ;;
                2) creaArchivo ;;
                3) existeFichero ;;
                4) listadoArchivos ;;
                5) contarArchivos ;;
                6) break ;;
        esac
done