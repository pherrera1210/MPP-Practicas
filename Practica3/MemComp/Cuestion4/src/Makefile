CC = gcc
CFLAGS = -Wall -O3 -std=c99 -g

# Parámetros por defecto (ajustables al invocar make)
N ?= 30000
M ?= 28000
N_GEN ?= 0
TAM_POB ?= 6
OUT_FILE ?= ../output/out

.PHONY: all omp run_omp clean

all: omp

omp: main.c mh.c io.c
	$(CC) $(CFLAGS) main.c mh.c io.c -lm -fopenmp -o omp -DTIMEGenPobIni

run_omp: omp
	mkdir -p $(dir $(OUT_FILE))
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 1  1 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 1  2 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 1  4 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 1  6 >> $(OUT_FILE)

	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 2  1 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 2  2 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 2  4 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 2  6 >> $(OUT_FILE)

	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 4  1 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 4  2 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 4  4 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 4  6 >> $(OUT_FILE)

	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 6  1 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 6  2 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 6  4 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 6  6 >> $(OUT_FILE)

	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 8  1 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 8  2 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 8  4 >> $(OUT_FILE)
	./omp $(N) $(M) $(N_GEN) $(TAM_POB) 8  6 >> $(OUT_FILE)

clean:
	rm -f omp
