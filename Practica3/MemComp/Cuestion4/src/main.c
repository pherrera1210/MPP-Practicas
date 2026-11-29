#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <sys/time.h>

#include "../include/io.h"

extern double aplicar_mh(const double *, int, int, int, int, int, int, int *);

#ifdef TIME
static double mseconds() {
	struct timeval t;
	gettimeofday(&t, NULL);
	return t.tv_sec*1000 + t.tv_usec/1000;
}
#endif

int main(int argc, char **argv)
{
//	Check Number of Input Args
	if(argc < 7) {
		fprintf(stderr,"Ayuda:\n"); 
		fprintf(stderr,"  ./programa n m nGen tamPob N_HILOS_INI N_HILOS_FIT\n");
		return(EXIT_FAILURE);
	}
	
	int n = atoi(argv[1]);
	int m = atoi(argv[2]);
	int n_gen = atoi(argv[3]);
	int tam_pob = atoi(argv[4]);
	int n_hilos_ini = atoi(argv[5]);
	int n_hilos_fit = atoi(argv[6]);
	
//	Check that 'm' is less than 'n'
	assert(m < n);
	
//	Generate matrix D with distance values among elements
	double *d = read_distances(n);
	
	#ifdef DEBUG
//		print_distances(d, n);
	#endif
	
//	Allocate memory for output data
	int *sol = (int *) malloc(m * sizeof(int));
	
	#ifdef TIME
		double ti = mseconds();
	#endif
	
//	Call Metaheuristic
	#ifdef DEBUG
		double value = aplicar_mh(d, n, m, n_gen, tam_pob, n_hilos_ini, n_hilos_fit, sol);
	#else
		(void)aplicar_mh(d, n, m, n_gen, tam_pob, n_hilos_ini, n_hilos_fit, sol);
	#endif

	
	#ifdef TIME
		double tf = mseconds();
		printf("Execution Time: %.2lf sec\n", (tf - ti)/1000);
	#endif
	
	
	#ifdef DEBUG
		print_solution(n, m, sol, value);
	#endif
	
	//	Free Allocated Memory	
	free(sol);

	free(d);

	return(EXIT_SUCCESS);
}
