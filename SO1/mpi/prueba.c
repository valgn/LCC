#include <stdio.h>
#include <mpi.h>
// Arreglar
int main(int argc, char** argv){
    int num_proc; int my_id;
    int value;
    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD , &my_id);
    MPI_Comm_size(MPI_COMM_WORLD , &num_proc);
    if(my_id == 0){
        scanf("%d", &value);
        MPI_Send(&value , 1 , MPI_INT , my_id+1 , 0,MPI_COMM_WORLD);
    }
    else if(my_id == num_proc-1){
        MPI_Recv(&value , 1, MPI_INT , my_id-1 , 0,MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        printf("Hello World. I'm procces %d y recibi %d\n", my_id, value);
        fflush(stdout);
    }
    else{
        MPI_Recv(&value , 1, MPI_INT , my_id-1 , 0,MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        printf("Hello World. I'm procces %d y recibi %d\n", my_id, value);
        fflush(stdout);
        MPI_Send(&value , 1 , MPI_INT , my_id+1 , 0 , MPI_COMM_WORLD);
    }
    
    MPI_Finalize();
}