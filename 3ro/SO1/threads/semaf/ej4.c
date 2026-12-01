#include <stdio.h>
#include <stdlib.h>
#include <semaphore.h>
#include <pthread.h>

#define BUFF_MAX 10
#define CANT_PROD 5
#define CANT_CONS 5

int buff[BUFF_MAX];
int in  = 0;
int out = 0;

pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

sem_t lugares;
sem_t ocupados;

void* producir(void* idx){
    for(int i = 0; 1; i++){
        sem_wait(&lugares);
        pthread_mutex_lock(&lock);
        buff[in] = i;
        printf("Se inserto %d en la pos: %d\n", i, in);
        in = (in + 1) % BUFF_MAX;
        pthread_mutex_unlock(&lock);
        sem_post(&ocupados);
    }
    return NULL;
}

void* consumir(void* idx){
    int num;
    for(int i = 0; 1; i++){
        sem_wait(&ocupados);
        pthread_mutex_lock(&lock);
        num = buff[out];
        printf("Se retorna %d en la pos: %d\n", num, out);
        out = (out + 1) % BUFF_MAX;
        pthread_mutex_unlock(&lock);
        sem_post(&lugares);
    }
    return NULL;
}


int main(){
    pthread_t prod[CANT_PROD];
    pthread_t cons[CANT_CONS];
    sem_init(&lugares, 0, BUFF_MAX);
    sem_init(&ocupados, 0 ,0);
    for(int i = 0; i < CANT_PROD;i++){
        pthread_create(&prod[i], NULL, producir, &i);
    }
    for(int i = 0; i < CANT_CONS;i++){
        pthread_create(&cons[i], NULL, consumir, &i);
    }

    for(int i = 0; i < CANT_PROD; i++){
        pthread_join(prod[i], NULL);
    }
    for(int i = 0; i < CANT_CONS; i++){
        pthread_join(cons[i], NULL);
    }
    return 0;
}
