#include <stdio.h>
#include <stdlib.h>
#include <mpi.h>

// mpicc program_name.c -o binary_file
// mpirun -np [number of processes] ./binary_file

#define N 100
int array[N];


int main(int argc, char** argv){
    
    MPI_Init(&argc, &argv);
    int process_rank; int size;
    int root_rank = 0;
    int porciones;
    int resultado = 0;
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Comm_rank(MPI_COMM_WORLD, &process_rank);

    if (process_rank == root_rank){ // Inicializar array
        for(int i = 0; i < N; i++) array[i] = 1;
        
    }
    
    int porcion_recolectada = N/size;
    int* porciones_array = malloc(sizeof(int) * porcion_recolectada);
    MPI_Scatter(array, porcion_recolectada, MPI_INT, porciones_array, porcion_recolectada, MPI_INT, 0, MPI_COMM_WORLD);
    

    int suma_local = 0;
    for(int i = 0; i < porcion_recolectada; i++) 
        suma_local += porciones_array[i];
    
    MPI_Reduce(&suma_local, &resultado, 1, MPI_INT, MPI_SUM, 0, MPI_COMM_WORLD);
    
    if(process_rank == root_rank) printf("El resultado es %d\n", resultado);

    free(porciones_array);
    MPI_Finalize();
}