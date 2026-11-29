CC = gcc
CFLAGS = -Wall -O3 -std=c99 -g

# Parámetros por defecto (ajustables al invocar make)
N ?= 30000
M ?= 28000
N_GEN ?= 0
TAM_POB ?= 6
N_HILOS_FIT ?= 1
OUT_FILE ?= ../output/out

.PHONY: all omp run_omp clean

all: omp

omp: main.c mh.c io.c
	$(CC) $(CFLAGS) main.c mh.c io.c -lm -fopenmp -o omp -DTIMEGenPobIni

run_omp: omp
	mkdir -p $(dir $(OUT_FILE))
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 1  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 2  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 4  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 6  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 8  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 10  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 12  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 14  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 16  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 18  $(N_HILOS_FIT) >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 20  $(N_HILOS_FIT) >> $(OUT_FILE)

clean:
	rm -f omp
