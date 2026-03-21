#!/bin/bash

FILENAME=$archivo

while true; do
    echo "1) Crear entorno"
    echo "2) Correr proceso"
    echo "3) Ordenar alumnos por padron"
    echo "4) Mostrar 10 notas mas altas de alumnos"
    echo "5) Buscar alumno por padron"
    echo "6) Salir"
    echo "-d) Desinstalar menu"

    read -p "Opción seleccionada: " opcion

    case $opcion in
        1)
            echo "Elegiste crear entorno"
            mkdir -p ./EPNro1/entrada
            mkdir -p ./EPNro1/salida
            mkdir -p ./EPNro1/procesado
            ;;
        2)
            echo "Elegiste la 2"
            ;;
        3)
            echo "Elegiste la 3"
            ;;
        4)
            echo "Top 10 notas mas altas"
            ;;
        5)
            echo "Elegiste buscar alumno por padron"
            ;;
        6)
            echo "Saliste del menu"
            exit
            ;;
        -d)
            echo "Elegiste desinstalar el menu"
            ;;

    esac
done
