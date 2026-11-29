#!/usr/bin/env bash
set -euo pipefail

# Parámetros opcionales por línea de comandos (por defecto los del enunciado)
N="${1:-15000}"
M="${2:-12500}"
N_GEN="${3:-0}"
TAM_POB="${4:-8}"
N_HILOS_FIT="${5:-1}"
SERIES=5

#HILOS=(1 2 4 6 8 10 12 14 16 18 20)
HILOS=(3 5 7 9 11)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

OUT_DIR="../output"
mkdir -p "$OUT_DIR"

echo "Compilando..."
make omp

# Ejecuta 5 series llamando al Makefile
for ((s = 1; s <= SERIES; s++)); do
    SERIE_FILE="${OUT_DIR}/serie_${s}.txt"
    : > "$SERIE_FILE"
    echo "Lanzando serie $s de $SERIES (n=$N, m=$M, tam_pob=$TAM_POB)..."
    make run_omp N="$N" M="$M" N_GEN="$N_GEN" TAM_POB="$TAM_POB" N_HILOS_FIT="$N_HILOS_FIT" OUT_FILE="$SERIE_FILE"
done

# Combina las 5 series y calcula la media por cada número de hilos
CSV_FINAL="${OUT_DIR}/medias_1nivel.csv"
echo "h;serie1;serie2;serie3;serie4;serie5;media" > "$CSV_FINAL"

for idx in "${!HILOS[@]}"; do
    h="${HILOS[$idx]}"
    linea_num=$((idx + 1))
    suma="0"
    fila="$h"

    for ((s = 1; s <= SERIES; s++)); do
        SERIE_FILE="${OUT_DIR}/serie_${s}.txt"
        # Extrae el último número decimal de la línea correspondiente a ese número de hilos
        t=$(sed -n "${linea_num}p" "$SERIE_FILE" | grep -Eo '[0-9]+([.][0-9]+)?' | tail -n 1)
        fila="${fila};${t}"
        suma=$(awk -v a="$suma" -v b="$t" 'BEGIN { printf "%.10f", a + b }')
    done

    media=$(awk -v s="$suma" -v k="$SERIES" 'BEGIN { printf "%.6f", s / k }')
    echo "${fila};${media}" >> "$CSV_FINAL"
    printf "h=%2d -> media = %s s\n" "$h" "$media"
done

echo "Tabla final guardada en: $CSV_FINAL"