#ifndef ___RORW_H___
#define ___RORW_H___

#include <pthread.h>

typedef struct _rorw{
    pthread_mutex_t lock;
    pthread_cond_t isntWriting;
    pthread_cond_t isntReading;
    int readers;
    int isWriting;
}rorw_lock_t;


#endif