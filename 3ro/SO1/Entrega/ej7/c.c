#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>
#include <semaphore.h>
#include <time.h>

sem_t tabaco, papel, fosforos, otra_vez;

sem_t tabacoSem, papelSem, fosforosSem;
pthread_mutex_t lock;
int isPaper = 0, isTobacco = 0, isMatch = 0;


void agente(){
    while (1){
        sem_wait(&otra_vez);
        int caso = random() % 3;
        if (caso != 0)
            sem_post(&fosforos);
        if (caso != 1)
            sem_post(&papel);
        if (caso != 2)
            sem_post(&tabaco);
    }
}

void fumar(int fumador)
{
    printf("Fumador %d: Puf! Puf! Puf!\n", fumador);
    sleep(1);
}

void* pusherA(void* id){
    while(1){

        int pid = id - (void*)0;
        sem_wait(&tabaco);
        pthread_mutex_lock(&lock);
        if(isPaper){
            isPaper = 0;
            sem_post(&fosforosSem);
        }
        else if(isMatch){
            isMatch = 0;
            sem_post(&papelSem);
        }
        else{
            isTobacco = 1;
        }
        pthread_mutex_unlock(&lock);
    }
}

void* pusherB(void* id){
    while(1){

    
        int pid = id - (void*)0;
        sem_wait(&papel);
        pthread_mutex_lock(&lock);
        if (isTobacco){
            isTobacco = 0;
            sem_post(&fosforosSem);
        }
        else if(isMatch){
            isMatch = 0;
            sem_post(&tabacoSem);
        }
        else{
            isPaper = 1;
        }
        pthread_mutex_unlock(&lock);
    }
}


void* pusherC(void* id){
    while(1){

        
        int pid = id - (void*)0;
        sem_wait(&fosforos);
        pthread_mutex_lock(&lock);
        if(isTobacco){
            isTobacco = 0;
            sem_post(&papelSem);
        }
        else if(isPaper){
            isPaper = 0;
            sem_post(&tabacoSem);
        }
        else{
            isMatch = 1;
        }
        pthread_mutex_unlock(&lock);
    }
}

void *fumador1(void *arg){
    while (1){

        sem_wait(&fosforosSem);
        fumar(1);
        sem_post(&otra_vez);
    }
}


void *fumador2(void *arg){
    while (1){
        sem_wait(&tabacoSem);
        fumar(2);
        sem_post(&otra_vez);
    }
}

void *fumador3(void *arg){
    while (1){
        sem_wait(&papelSem);
        fumar(3);
        sem_post(&otra_vez);
    }
}

int main()
{
    srand(time(NULL));
    pthread_t s1, s2, s3;
    sem_init(&tabaco, 0, 0);
    sem_init(&papel, 0, 0);
    sem_init(&fosforos, 0, 0);
    sem_init(&otra_vez, 0, 1);
    pthread_t pa, pb, pc;


    sem_init(&tabacoSem, 0, 0);
    sem_init(&papelSem, 0, 0);
    sem_init(&fosforosSem, 0, 0);
    pthread_mutex_init(&lock, NULL);

    pthread_create(&pa, NULL, pusherA, 1 + (void*)0);
    pthread_create(&pb, NULL, pusherB, 2 + (void*)0);
    pthread_create(&pc, NULL, pusherC, 3 + (void*)0);

    pthread_create(&s1, NULL, fumador1, NULL);
    pthread_create(&s2, NULL, fumador2, NULL);
    pthread_create(&s3, NULL, fumador3, NULL);
    
    agente();

    return 0;
}
