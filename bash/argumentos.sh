#!/bin/bash
echo "nombre del script: $0"
echo "primer argumento: $1"
echo "segundo argumento: $2"
echo "número de argumentos: $#"
echo "lista de argumentos: $@"
if [ $# -le 2 ]
then
        echo "esta bien"
else
        echo "demasiados parametros"
fi