#include <stdio.h>
#include <omp.h>

#define CANT_VISITANTES 20000
#define NUM_THREADS 4

int visitantes = 0;

volatile int turno[NUM_THREADS] = {0};
volatile int flag[NUM_THREADS] = {0};


int obtener_maximo() {
    int max = 0;
    for (int i = 0; i < NUM_THREADS; i++) {
        if (turno[i] > max) {
            max = turno[i];
        }
    }
    return max;
}


void molinete(int thid){
    int id = thid;
    for(int i = 0; i < CANT_VISITANTES; i++){
        flag[id] = 1;
        #pragma omp flush(flag)    
        turno[id] = 1 + obtener_maximo(turno);
        #pragma omp flush(turno)
        flag[id] = 0;    
        #pragma omp flush(flag)
        for(int j = 0; j < NUM_THREADS; j++){
            while (flag[j]){;}
            
            while((turno[j] != 0 && turno[j] < turno[id]) || (turno[id] == turno[j] && j < id))   {;}
            
            
        }

        visitantes++;

        turno[id] = 0;
        
    }
}


int main(){
    omp_set_num_threads(NUM_THREADS);
    
    #pragma omp parallel
    {
        int id = omp_get_thread_num();
        
        molinete(id);
        

    }
   



     
    printf("Total visitates: %d\n", visitantes);
    return 0;
}