#!/bin/bash

# cria um ambiente virtual para instalar as coisas necessarias
python3 -m venv trabalho_leonardo

# ativa o ambiente virtual
source trabalho_leonardo/bin/activate

# instala as bibliotecas necessarias
pip install -r ./requirements.txt

# compila os programas
make run

PROGRAMS=(
    "./src/omp/tarefa_d_arrumada"
    "./src/omp/tarefa_d_ingenua"
    "./src/omp/tarefa_c_for_simd"
    "./src/omp/tarefa_c_simd"
    "./src/seq/tarefa_c"
)

OUT_D=results_D.csv
OUT_C=results_C.csv
RUNS=5

Ns=(100000 500000 1000000)
# Ks=(20 24 28) # não é usado
# Bs=(32 256 4096) # não é usado
THREADS=(1 2 4 8 16)

# export OMP_PROC_BIND=close
# export OMP_PLACES=cores

echo "task, n, threads, iteration, total_us, kernel_us" > $OUT_C
echo "task, n, threads, iteration, total_us, kernel_us" > $OUT_D

for PROG in "${PROGRAMS[@]}"; do
    PROG_NAME=$(basename "$PROG")

    if [[ $PROG == *"seq"* ]]; then
        for N in "${Ns[@]}"; do
            for ((i=1; i<=RUNS; i++)); do
                # echo "running $PROG_NAME with $N elements in $T threads for $i times"
                read TOTAL KERNEL <<< $($PROG 1 $N)

                echo "$PROG_NAME,$N, 1,$i,$TOTAL, $KERNEL" | tee -a "$OUT_C"

            done
        done
    else
        for N in "${Ns[@]}"; do
            for T in "${THREADS[@]}"; do
                for ((i=1; i<=RUNS; i++)); do
                    # echo "running $PROG_NAME with $N elements in $T threads for $i times"
                    read TOTAL KERNEL <<< $(taskset -c 0-$((T-1)) \
                    $PROG $T $N)

                    if [[ $PROG == *"tarefa_c"* ]]; then
                        echo "$PROG_NAME,$N,$T,$i,$TOTAL,$KERNEL" | tee -a "$OUT_C"
                    else
                        echo "$PROG_NAME,$N,$T,$i,$TOTAL,$KERNEL" | tee -a "$OUT_D"
                    fi
                done
            done
        done
    fi

done


