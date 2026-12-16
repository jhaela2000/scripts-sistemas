#!/bin/bash
read -p "introduce la nota (1-10)" nota
if [ "$nota" -le "10" ]; then
        case "$nota" in
                [0-4]) echo "suspendido";;
                5) echo "suficiente" ;;
                6) echo "bien" ;;
                [7-8]) echo "notable" ;;
                *) echo "sobresaliente";;
        esac
else echo "el nota indicada no es correcta $nota"
fi