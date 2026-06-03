#ifndef __MY_COND_H__
#define __MY_COND_H__

#include <pthread.h>
#include <semaphore.h>


struct cond_t {
    sem_t sem;
    sem_t handshake;
    pthread_mutex_t lock;
    int waiting;
};

// Inicializa la variable de condición.
void cond_init(struct cond_t *cond);

// Espera a que signalice o broadcastee la variable cond.
void cond_wait(struct cond_t *cond, pthread_mutex_t *mutex);

// Signaliza la varibale cond.
void cond_signal(struct cond_t *cond);

// Broadcastea la variable cond.
void cond_broadcast(struct cond_t *cond);

// Detruye la variable cond.
void cond_destroy(struct cond_t *cond);

#endif
