#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <semaphore.h>
#include "my_cond.h"


void cond_init(struct cond_t *cond){
    sem_init(&cond->sem, 0, 0);
    sem_init(&cond->handshake, 0, 0);
    pthread_mutex_init(&cond->lock, NULL);
    cond->waiting = 0;
}

void cond_wait(struct cond_t *c, pthread_mutex_t *lock) {
    pthread_mutex_lock(&c->lock);
    c->waiting++;
    pthread_mutex_unlock(&c->lock);

    pthread_mutex_unlock(lock);

    sem_wait(&c->sem);
    sem_post(&c->handshake);

    pthread_mutex_lock(lock);
}

void cond_signal(struct cond_t *c) {
    pthread_mutex_lock(&c->lock);
    if (c->waiting > 0) {
        c->waiting--;
        sem_post(&c->sem); 
        sem_wait(&c->handshake);
    }
    pthread_mutex_unlock(&c->lock);
}

void cond_broadcast(struct cond_t *cond){
    pthread_mutex_lock(&cond->lock);
    for(int i = 0; i < cond->waiting; i++) 
        sem_post(&cond->sem);
    while (cond->waiting > 0) {
        cond->waiting--; 
        sem_wait(&cond->handshake); 
    } 
    pthread_mutex_unlock(&cond->lock);
}

void cond_destroy(struct cond_t *c){
    pthread_mutex_destroy(&c->lock);
    sem_destroy(&c->sem);
}