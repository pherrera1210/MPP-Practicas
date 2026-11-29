#!/usr/bin/env bash
set -euo pipefail

N="${1:-5000}"
M="${2:-2000}"
N_GEN="${3:-1}"
TAM_POB="${4:-360}"
M_RATE="${5:-0.1}"

REPS=5
PROCS=(1 2 4 6 12 18 24 30)

BIN="./mpi"
OUT_DIR="../output"
OUT_FILE="${OUT_DIR}/mpi_tiempos.txt"

mkdir -p "$OUT_DIR"

if [[ ! -x "$BIN" ]]; then
    echo "Compilando ejecutable $BIN..."
    make mpi
fi

echo "# np    t_total    t_cmp    t_cmc    t_ord" > "$OUT_FILE"

for np in "${PROCS[@]}"; do
    for (( r=1; r<=REPS; r++ )); do
        echo "Ejecutando np=$np (rep $r/$REPS)..."
        mpirun --oversubscribe -np "$np" "$BIN" "$N" "$M" "$N_GEN" "$TAM_POB" "$M_RATE" >> "$OUT_FILE"
    done
done

echo "Resultados guardados en: $OUT_FILE"