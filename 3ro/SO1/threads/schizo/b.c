#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <pthread.h>
#include <semaphore.h>




typedef struct _rorw{
    pthread_mutex_t lock;
    pthread_cond_t isntWriting;
    pthread_cond_t isntReading;
    int readers;
    int isWriting;
    int writersWaiting;
}rorw_lock_t;


#define M 5
#define N 5

#define ARRLEN 1024
int arr[ARRLEN];

rorw_lock_t rorw;

void rorw_lock_init(rorw_lock_t* rorw){
    pthread_mutex_init(&(rorw->lock), NULL);
    pthread_cond_init(&(rorw->isntReading), NULL);
    pthread_cond_init(&(rorw->isntWriting), NULL);
    rorw->readers = 0;
    rorw->isWriting = 0;
    rorw->writersWaiting = 0;
}

void rorw_reader_lock(rorw_lock_t* rorw){
    pthread_mutex_lock(&(rorw->lock));
    while(rorw->isWriting || rorw->writersWaiting != 0){
        pthread_cond_wait(&(rorw->isntWriting), &(rorw->lock));
    }
    rorw->readers++;
    pthread_mutex_unlock(&(rorw->lock));
}

void rorw_writer_lock(rorw_lock_t* rorw){
    pthread_mutex_lock(&(rorw->lock));
    rorw->writersWaiting++;
    while(rorw->isWriting){
        pthread_cond_wait(&(rorw->isntReading), &(rorw->lock));
    }
    rorw->isWriting = 1;
    rorw->writersWaiting--;
    pthread_mutex_unlock(&(rorw->lock));
}

void rorw_writer_unlock(rorw_lock_t* rorw){
    pthread_mutex_lock(&(rorw->lock));
    rorw->isWriting = 0;
    pthread_cond_broadcast(&(rorw->isntWriting));
    pthread_cond_signal(&(rorw->isntReading));
    pthread_mutex_unlock(&(rorw->lock));
}

void rorw_reader_unlock(rorw_lock_t* rorw){
    pthread_mutex_lock(&(rorw->lock));
    rorw->readers--;
    if(rorw->readers == 0) pthread_cond_signal(&(rorw->isntReading));
    pthread_mutex_unlock(&(rorw->lock));
}

void *escritor(void *arg)
{
    int i;
    int num = arg - (void *)0;
    
    while (1)
    {
        sleep(random() % 3);
        rorw_writer_lock(&rorw);
        printf("Escritor %d escribiendo\n", num);
        for (i = 0; i < ARRLEN; i++)
            arr[i] = num;

        rorw_writer_unlock(&rorw);
    }
    return NULL;
}


void *lector(void *arg)
{
    int v, i;
    int num = arg - (void *)0;
    while (1)
    {
        sleep(random() % 3);
        rorw_reader_lock(&rorw);
        v = arr[0];
        for (i = 1; i < ARRLEN; i++)
        {
            if (arr[i] != v)
                break;
        }
        if (i < ARRLEN)
            printf("Lector %d, error de lectura\n", num);
        else
            printf("Lector %d, dato %d\n", num, v);
        rorw_reader_unlock(&rorw);
    }
    return NULL;
}

int main()
{
    pthread_t lectores[M], escritores[N];
    int i;
    rorw_lock_init(&rorw);

    
    for (i = 0; i < M; i++)
        pthread_create(&lectores[i], NULL, lector, i + (void *)0);
    for (i = 0; i < N; i++)
        pthread_create(&escritores[i], NULL, escritor, i + (void *)0);
    pthread_join(lectores[0], NULL); /* Espera para siempre */
    return 0;
}