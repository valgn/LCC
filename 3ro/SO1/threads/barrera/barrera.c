#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <ctype.h>
#include <pthread.h>
#include <fcntl.h>
#include <errno.h> // Necesario para EAGAIN y EWOULDBLOCK
#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <sys/epoll.h>

pthread_barrier_t barrera;

void* thread_func(void* arg){
    printf("Hilo %ld antes de la barrera\n", (long)arg);
    pthread_barrier_wait(&barrera);
    printf("Hilo %ld dsp de la barrera\n", (long)arg);
}

int main(){
    pthread_t threads[3];
    pthread_barrier_init(&barrera, NULL, 3);
    for(int i = 0; i < 3; i++) pthread_create(&threads[i], NULL, thread_func, (void*)i);
    for(int i = 0; i < 3; i++) pthread_join(threads[i], NULL);
    
    pthread_barrier_destroy(&barrera);
    return 0;
}