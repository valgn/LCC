#include <stdio.h>
#include <stdlib.h>
#include <mpi.h>

#define N 1024

int main(int argc, char** argv){
    MPI_Init(&argc, &argv);
    int rank, size;
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    int filas_locales = N / size;
    
    int* A = NULL;
    int* x = NULL;
    
    int* v = malloc(sizeof(int) * N);
    int* A_porciones = malloc(sizeof(int) * filas_locales * N);
    int* x_partes = calloc(filas_locales, sizeof(int));


    if(rank == 0){
        A = malloc(sizeof(int) * N * N);
        x = malloc(sizeof(int) * N);
        for(int i = 0; i < N*N; i++) A[i] = 1;
        for(int i = 0; i < N; i++) v[i] = 2;
    }

    MPI_Bcast(v, N, MPI_INT, 0, MPI_COMM_WORLD);

    MPI_Scatter(A, filas_locales * N, MPI_INT, 
                A_porciones, filas_locales * N, MPI_INT, 
                0, MPI_COMM_WORLD);

    for(int i = 0; i < filas_locales; i++){
        for(int j = 0; j < N; j++){
            x_partes[i] += A_porciones[i * N + j] * v[j];
        }
    }
    MPI_Gather(x_partes, filas_locales, MPI_INT, x, filas_locales, MPI_INT, 0, MPI_COMM_WORLD);
    if(rank == 0){
        printf("Producto finalizado x[0]  = %d\n", x[1]);
        free(A);
        free(x);
    }
    free(A_porciones);
    free(x_partes);
    free(v);
    MPI_Finalize();
    return 0;
    
}