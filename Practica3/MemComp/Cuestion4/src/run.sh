#!/usr/bin/env bash
set -euo pipefail

# Parámetros opcionales por línea de comandos (calibrados a N=15000, M=12500, TAM_POB=8)
N="${1:-15000}"
M="${2:-12500}"
N_GEN="${3:-0}"
TAM_POB="${4:-8}"
SERIES=5

HILOS_INI=(1 2 4 6 8)
HILOS_FIT=(1 2 4 6)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

OUT_DIR="../output"
mkdir -p "$OUT_DIR"

echo "Compilando..."
make omp

# Ejecuta 5 series llamando al Makefile
for ((s = 1; s <= SERIES; s++)); do
    SERIE_FILE="${OUT_DIR}/serie2n_${s}.txt"
    : > "$SERIE_FILE"
    echo "Lanzando serie $s de $SERIES (n=$N, m=$M, tam_pob=$TAM_POB)..."
    make run_omp N="$N" M="$M" N_GEN="$N_GEN" TAM_POB="$TAM_POB" OUT_FILE="$SERIE_FILE"
done

# Combina las 5 series y calcula la media por cada pareja (h1, h2)
CSV_FINAL="${OUT_DIR}/medias_2niveles.csv"
echo "h1;h2;serie1;serie2;serie3;serie4;serie5;media" > "$CSV_FINAL"

linea_num=0
for h1 in "${HILOS_INI[@]}"; do
    for h2 in "${HILOS_FIT[@]}"; do
        linea_num=$((linea_num + 1))
        suma="0"
        fila="${h1};${h2}"

        for ((s = 1; s <= SERIES; s++)); do
            SERIE_FILE="${OUT_DIR}/serie2n_${s}.txt"
            t=$(sed -n "${linea_num}p" "$SERIE_FILE" | grep -Eo '[0-9]+([.][0-9]+)?' | tail -n 1)
            if [[ -z "${t:-}" ]]; then
                echo "Error: no se pudo leer tiempo en $SERIE_FILE línea $linea_num (h1=$h1, h2=$h2)" >&2
                exit 1
            fi
            fila="${fila};${t}"
            suma=$(awk -v a="$suma" -v b="$t" 'BEGIN { printf "%.10f", a + b }')
        done

        media=$(awk -v s="$suma" -v k="$SERIES" 'BEGIN { printf "%.6f", s / k }')
        echo "${fila};${media}" >> "$CSV_FINAL"
        printf "h1=%2d, h2=%2d -> media = %s s\n" "$h1" "$h2" "$media"
    done
done

echo "Tabla final guardada en: $CSV_FINAL"