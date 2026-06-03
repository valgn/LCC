#include <stdio.h>
#include <stdlib.h>
#include <mpi.h>

#define N 100

int main(int argc, char** argv){
    MPI_Init(&argc, &argv);

    int proc_rank;  int quant_proc;
    MPI_Comm_rank(MPI_COMM_WORLD, &proc_rank); MPI_Comm_size(MPI_COMM_WORLD, &quant_proc);

    int send_val = proc_rank;
    int recv_val = 0;
    int suma = send_val;
    int next = (proc_rank+1) % quant_proc;
    int prev = (proc_rank - 1 + quant_proc) % quant_proc;
    for(int i = 0; i < quant_proc - 1; i++){
            MPI_Sendrecv(&send_val, 1, MPI_INT, next, 0,
                        &recv_val, 1, MPI_INT, prev, 0,
                        MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        

        suma += recv_val;
        send_val = recv_val;
    }
    printf("Proceso %d: La suma es %d\n", proc_rank, suma);
    MPI_Finalize();
}