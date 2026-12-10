#!/bin/bash
fichero="$1"
divisor=14

total_lineas=$(wc -l < "$fichero")
lineas_corte=$(( total_lineas / divisor ))

head -n "$lineas_corte" "$fichero" > "${fichero}.tmp"
mv "${fichero}.tmp" "$fichero"

echo "$fichero cortado: de $total_lineas a $lineas_corte líneas."
