#ifndef ___BARRIER_LIB___H
#define ___BARRIER_LIB___H

#include <semaphore.h>

#include <pthread.h>

struct _barrier {
    int cant;
    int count;
    int bin;
    pthread_cond_t cond;
    pthread_mutex_t lock;
};

void barrier_init(struct _barrier* b, int w);

void barrier_wait(struct _barrier* b, int id);


#endif
