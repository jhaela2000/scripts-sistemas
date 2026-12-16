#!/bin/bash
particiones(){
        df -h
}

home() {
        cat /etc/passwd|grep -v "nologin"|cut -d":" -f6| sort
}

usuarios() {
        grep -v "nologin" /etc/passwd | wc -l |cut -d" " -f1
}

reiniciar() {
        reboot
}
clear
echo "*****************************"
echo "   FELIZ NAVIDAD SYSADMIN    "
echo "*****************************"
echo "1. Estado de las particiones"
echo "2. Listado de los home de los usuarios ordenado"
echo "3. Número de usuarios del sistema"
echo "4. Reiniciar el sistema"
read -r -p "¿Qué quieres ejecutar hoy?: " opcion
case "$opcion" in
        1) particiones ;;
        2) home ;;
        3) usuarios ;;
        4) reiniciar ;;
        *) echo  "Opcion incorrecta";;
esac