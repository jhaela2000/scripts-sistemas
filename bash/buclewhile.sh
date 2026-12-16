#!/bin/bash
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
        1) df -h ;;
        2) cat /etc/passwd|grep -v "nologin"|cut -d":" -f6| sort ;;
        3) grep -v "nologin" /etc/passwd | wc -l |cut -d" " -f1 ;;
        4) reboot ;;
        *) echo  "Opcion incorrecta";;
esac