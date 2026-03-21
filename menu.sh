#!/bin/bash

if [ "$1" = "-d" ]; then
    pkill -f consolidar.sh
    rm -rf ~/TP1_Bash/EPNro1
    echo "Entorno eliminado y proceso matado"
    exit
fi

while true; do
    echo ""
    echo "1) Crear entorno"
    echo "2) Correr proceso"
    echo "3) Ordenar por padrón"
    echo "4) Top 10 notas"
    echo "5) Buscar padrón"
    echo "6) Salir"
    read opcion
    case $opcion in
        1)
            mkdir -p ~/TP1_Bash/EPNro1/entrada
            mkdir -p ~/TP1_Bash/EPNro1/salida
            mkdir -p ~/TP1_Bash/EPNro1/procesado
            cp consolidar.sh "$HOME/EPNro1/consolidar.sh" 
            echo "Entorno creado."
            ;;

        2)
            if pgrep -f consolidar.sh > /dev/null; then
                echo "Ya esta corriendo"
            else
                bash ~/TP1_Bash/EPNro1/consolidar.sh ~/TP1_Bash/EPNro1 "$FILENAME" &
                echo "Proceso iniciado"
            fi
            ;;

        3)
            if [ -f ~/TP1_Bash/EPNro1/salida/$FILENAME.txt ]; then
                sort -n -k1 ~/TP1_Bash/EPNro1/salida/$FILENAME.txt
            else
                echo "No existe archivo."
            fi
            ;;

        4)
            if [ -f ~/TP1_Bash/EPNro1/salida/$FILENAME.txt ]; then
                sort -nr -k5 ~/TP1_Bash/EPNro1/salida/$FILENAME.txt | head -n 10
            else
                echo "No existe archivo."
            fi
            ;;

        5)
            if [ -f ~/TP1_Bash/EPNro1/salida/$FILENAME.txt ]; then
                echo "Ingresá padrón:"
                read padron
                grep "^$padron" ~/TP1_Bash/EPNro1/salida/$FILENAME.txt
            else
                echo "No existe archivo."
            fi
            ;;

        6)
            exit
            ;;
    esac
done
