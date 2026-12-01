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


#define N 1000
#define W 4
#define ITERS 10
#define CANT 10

struct _barrier{
    int cant;
    int count;
    pthread_cond_t allDone;
    pthread_mutex_t lockAux;
    pthread_mutex_t lockCount;
};

struct _barrier barrier;

void* tomar_auxiliar(void* arg){
    pthread_mutex_lock(&barrier.lockAux);
    pthread_mutex_lock(&barrier.lockCount);
    printf("Auxiliar tomo los locks\n");
    while(barrier.count != 0){
        pthread_cond_wait(&barrier.allDone, &barrier.lockCount);
    }
    barrier.count = barrier.cant;
    pthread_mutex_unlock(&barrier.lockCount);
    pthread_mutex_unlock(&barrier.lockAux);
}

void barrier_init(struct _barrier* b, int n){
    pthread_mutex_init(&(b->lockAux), NULL);
    pthread_mutex_init(&(b->lockCount), NULL);
    pthread_cond_init(&(b->allDone), NULL);
    b->count = n;
    b->cant = n;
    pthread_t hiloAux;
}

void barrier_wait(struct _barrier*b) {
    pthread_mutex_lock(&b->lockCount);
    printf("Esperando en la barrera\n");
    pthread_t hiloAux;
    if(b->count == b->cant) {
        pthread_create(&hiloAux, NULL, tomar_auxiliar ,NULL);
    }
    b->count--;
    if (b->count==0){
        pthread_mutex_unlock(&b->lockCount);
        pthread_cond_signal(&b->allDone);
    }
    pthread_mutex_unlock(&b->lockCount);
    printf("Desbloquee, %d\n", b->count);
    pthread_mutex_lock(&b->lockAux);
    pthread_mutex_unlock(&b->lockAux);    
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
        barrier_wait(&barrier);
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
