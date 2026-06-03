#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

#define BUFF_MAX 10
#define CANT_PROD 5
#define CANT_CONS 5

int buff[BUFF_MAX];
int in  = 0;

pthread_cond_t nonFull = PTHREAD_COND_INITIALIZER;
pthread_cond_t is_non_empty = PTHREAD_COND_INITIALIZER;
pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

void* produ(void* idx){
    for(int i = 0; 1; i++){
        pthread_mutex_lock(&lock);
        while(in == BUFF_MAX){
            pthread_cond_wait(&nonFull, &lock);
        }
        buff[in] = i;
        printf("Se inserto %d en %d\n", i, in);
        in = in + 1;
        pthread_cond_signal(&is_non_empty);
        pthread_mutex_unlock(&lock);
    }
    return NULL;
}

void* consu(void* idx){
    int ret;
    for(int i = 0; 1; i++){
        pthread_mutex_lock(&lock);
        while(in == 0){
            pthread_cond_wait(&is_non_empty, &lock);
        }
        in = in - 1;
        ret = buff[in]; 
        printf("Se retorna %d\n", ret);
        pthread_cond_signal(&nonFull);
        pthread_mutex_unlock(&lock);
    }

    return NULL;
}

int main(){
    pthread_t prod[CANT_PROD];
    pthread_t cons[CANT_CONS];

    for(int i = 0; i < CANT_PROD;i++){
        pthread_create(&prod[i], NULL, produ, &i);
    }
    for(int i = 0; i < CANT_CONS;i++){
        pthread_create(&cons[i], NULL, consu, &i);
    }

    for(int i = 0; i < CANT_PROD; i++){
        pthread_join(prod[i], NULL);
    }
    for(int i = 0; i < CANT_CONS; i++){
        pthread_join(cons[i], NULL);
    }
    return 0;
}
