#!/bin/bash
read -p "introduce la nota entre 0 y 10:" nota
if  [ "$nota" -ge 0 ] && [ "$nota" -le 10 ]; then
        if [ "$nota" -lt 5 ]; then
                echo "suspendido pringao"
        else if [ "$nota" -eq 5 ]; then
                echo "tienes un $nota (suficiente)"
             else if [ "$nota" -eq 6 ];then
                     echo "tienes un $nota (BIEN)"
                  else if [ "$nota" -eq 7 ] || [ "$nota" -eq 8 ];then
                     echo "tienes un $nota (NOTABLE)"
                        else
                            echo "tienes un $nota (SOBRESALIENTE)"
                        fi
                  fi
             fi
        fi
else echo "la nota introducida no está entre 0 y 10 $nota"
fi