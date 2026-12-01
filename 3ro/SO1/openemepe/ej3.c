#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <omp.h>

#define N 500000000

int main() {
    // Asignación de 2GB de memoria en el Heap
    int *arr = (int*)malloc(N * sizeof(int));
    if (arr == NULL) {
        printf("Error: Memoria insuficiente.\n");
        return 1;
    }

    // Inicialización de datos. Se usa una fórmula para evitar el overhead 
    // y falta de seguridad de concurrencia de rand() en el llenado.
    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        arr[i] = i;
    }
    // Se inserta el mínimo absoluto en una posición arbitraria para validación
    arr[N / 2] = -1; 

    int threads_to_test[] = {2, 4, 8, 16};
    int num_tests = sizeof(threads_to_test) / sizeof(threads_to_test[0]);

    // 1. Ejecución Secuencial
    double t_start = omp_get_wtime();
    int min_seq = INT_MAX;
    
    for (int i = 0; i < N; i++) {
        if (arr[i] < min_seq) {
            min_seq = arr[i];
        }
    }
    
    double t_seq = omp_get_wtime() - t_start;
    printf("[Secuencial] Mínimo: %d | Tiempo: %f s\n\n", min_seq, t_seq);

    // 2. Ejecución Paralela (Reducción)
    for (int t = 0; t < num_tests; t++) {
        int threads = threads_to_test[t];
        omp_set_num_threads(threads);
        
        double t_start_par = omp_get_wtime();
        int min_par = INT_MAX;
        
        #pragma omp parallel for reduction(min:min_par)
        for (int i = 0; i < N; i++) {
            if (arr[i] < min_par) {
                min_par = arr[i];
            }
        }
        
        double t_par = omp_get_wtime() - t_start_par;
        printf("[Paralelo | %d Hilos] Mínimo: %d | Tiempo: %f s\n", threads, min_par, t_par);
    }

    free(arr);
    return 0;
}