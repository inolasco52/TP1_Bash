#!/bin/bash

while true; do
    for archivo in "$1/entrada/"*.txt; do
        if [ -e "$archivo" ]; then
            cat "$archivo" >> "$1/salida/$2.txt"
            mv "$archivo" "$1/procesado/"
        fi
    done

    sleep 1
done
