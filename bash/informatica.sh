#!/bin/bash
#ciclo (asir, daw, dam)
read -p "introduce el ciclo (asir, daw, dam): " ciclo
#poblacion (mislata, otras...)
read -p "introduce la población: " poblacion

#si (ciclo = asir) Y (poblacion = mislata) entonces
if [ "$ciclo" = "asir" ] || [ "$ciclo" = "daw" ] && [ "$poblacion" = "mislata" ]; then
        echo "somos los mejores"
#sino
else
        echo "paquetes"
#finsi
fi