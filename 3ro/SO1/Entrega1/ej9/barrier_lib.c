#include <pthread.h>
#include <semaphore.h>
#include "barrier_lib.h"


void barrier_init(struct _barrier* b, int w) {
    b->cant = w;
    b->count = w;
    b->bin = 0;
    pthread_cond_init(&b->cond, NULL);
    pthread_mutex_init(&b->lock, NULL);
}

void barrier_wait(struct _barrier* b, int id) {
    pthread_mutex_lock(&b->lock);
    int ciclo_actual = b->bin;
    b->count--;
    
    if(b->count == 0){
        b->bin = !b->bin;
        b->count = b->cant;
        pthread_cond_broadcast(&b->cond);
    }
    while(ciclo_actual == b->bin) pthread_cond_wait(&b->cond, &b->lock);
    
    pthread_mutex_unlock(&b->lock);
    
}
