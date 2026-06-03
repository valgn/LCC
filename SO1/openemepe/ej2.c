/*
Ej. 2 (Suma Paralela). Escriba utilizando OpenMP un algoritmo que calcule la suma de un arreglo
de N = 5 × 108 doubles. Compare la performance con la implementaci´on secuencial usando distintos
n´umeros de hilos. Compare tambi´en con una versi´on paralela que usa un mutex para proteger la variable
que lleva la suma.

*/
#include <stdio.h>
#include <omp.h>

#define N 500000000
double arr[N];

int main(){
    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        arr[i] = 1.0;
    }
    // Secuencial
    double t_start = omp_get_wtime();
    double sum_seq = 0.0;
    for(int i = 0; i<N; i++){
        sum_seq = sum_seq + arr[i];
    }
    double t_end = omp_get_wtime() - t_start;
    printf("SEC: tardo %lf y sumo %.1f\n", t_end, sum_seq);

    //Ejecucion paralela
    int num_threads[3] = {2,4,8};
    for(int t = 0; t < 3; t++){
        int threads = num_threads[t];
        omp_set_num_threads(threads);
        double t_start_omp = omp_get_wtime();
        double sum_omp = 0.0;
        #pragma omp parallel for reduction (+: sum_omp)
            for(int i = 0; i < N; i++){
                sum_omp += arr[i];
            }
        double t_end_omp = omp_get_wtime() - t_start_omp;
        printf("OMP: tardo %lf y sumo %.1f\n", t_end_omp, sum_omp);
           
    }
    return 0;
}
