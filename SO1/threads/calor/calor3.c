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
#include <math.h>
#include <semaphore.h>


#define N 1000
#define W 4
#define ITERS 10
#define CANT 10

struct _barrier{
    int cant;
    int count;
    sem_t sem;
    pthread_mutex_t lock;
};

struct _barrier barrier;

void barrier_init(struct _barrier* b, int n){
    pthread_mutex_init(&(b->lock), NULL);
    sem_init(&b->sem, 0, 0);
    b->count = n;
    b->cant = n;
}

void barrier_wait(struct _barrier*b, int id) {
    pthread_mutex_lock(&b->lock);
    printf("Soy el hilo %d y lockee. Count = %d\n", id, b->count);
    b->count--;
    if(b->count == 0){
        for(int i = 0; i < W; i++)
            sem_post(&b->sem);
        sem_wait(&b->sem);
        b->count = b->cant;
        printf("Soy el ultimo hilo %d y tire la posta\n", id);
        pthread_mutex_unlock(&b->lock);
    }
    else{
    pthread_mutex_unlock(&b->lock);
    printf("H: %d, unlock. Count : %d\n", id, b->count);
    sem_wait(&b->sem);
    printf("Soy el hilo %d y pase el semaforo\n", id);
    }
}

float arr1[N], arr2[N];

void calor(float *arr, int lo, int hi, float *arr2){
    int i;
    for (i = lo; i < hi; i++){
        int m = arr[i];
        int l = i > 0 ? arr[i - 1] : m;
        int r = i < N - 1 ? arr[i + 1] : m;
        arr2[i] = m + (l - m) / 1000.0 + (r - m) / 1000.0;
    }
}

int min(int a, int b){
    if (a < b) return a;
    else return b;  
}

/* Dado un array de [n], devuelve el punto de corte [i] de los [m] totales. */
static inline int cut(int n, int i, int m){
    return i * (n / m) + min(i, n % m);
}


void *thr(void *arg){
    int id = arg - (void *)0; /* 0 <= id < W */
    printf("soy el hilo %d\n", id);
    int lo = cut(N, id, W), hi = cut(N, id + 1, W);
    int i;
    for (i = 0; i < ITERS; i++)
    {
        calor(arr1, lo, hi, arr2);
        barrier_wait(&barrier, id);
        calor(arr2, lo, hi, arr1);
    }
}

int main()
{
	pthread_t w[W];
	float f;
	int i;
    barrier_init(&barrier, W);
	/*
	 * No cambiamos la semilla, por lo que este programa
	 * debería ser determinista
	 */
	for (i = 0; i < N; i++)
		arr1[i] = rand() / 10000.0;

	for (i = 0; i < W; i++)
		pthread_create(&w[i], NULL, thr, i + (void*)0);

	for (i = 0; i < W; i++)
		pthread_join(w[i], NULL);

	f = 0;
	for (i = 0; i < N; i++)
		f += arr1[i];
	f /= N;

	/* Imprimimos temperatura promedio, siempre debería dar igual */
	printf("Temp promedio: %f\n", f);
	return 0;
}
