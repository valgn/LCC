#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <semaphore.h>

#define N 1000
#define W 4
#define ITERS 10000

struct _barrier {
  int cant;
  int count;
  int cant_ya_pasaron;
  pthread_cond_t ya_pasaron;
  sem_t sem;
  pthread_mutex_t lock;
  pthread_mutex_t lock_aux;
};

struct _barrier barrier;

void barrier_init(struct _barrier* b) {
  b->cant = W;
  b->count = W;
  b->cant_ya_pasaron = 0;
  pthread_mutex_init(&b->lock, NULL);
  pthread_mutex_init(&b->lock_aux, NULL);
  pthread_cond_init(&b->ya_pasaron, NULL);
  sem_init(&b->sem, 0, 0);
}

void barrier_wait(struct _barrier* b, int id) {
  pthread_mutex_lock(&b->lock);
  b->count--;

  if(b->count == 0) {
    for (int i = 0; i < b->cant-1; i++) sem_post(&b->sem);
    
    b->count = b->cant;

    pthread_mutex_lock(&b->lock_aux);
    while (b->cant_ya_pasaron < b->cant-1) {
      pthread_cond_wait(&b->ya_pasaron, &b->lock_aux);
    }
    b->cant_ya_pasaron = 0;
    pthread_mutex_unlock(&b->lock_aux);

    pthread_mutex_unlock(&b->lock);

  } else {
    pthread_mutex_unlock(&b->lock);
    sem_wait(&b->sem);

    pthread_mutex_lock(&b->lock_aux);
    b->cant_ya_pasaron++;

    if(b->cant_ya_pasaron >= b->cant-1) {
      pthread_cond_signal(&b->ya_pasaron);
    }
    pthread_mutex_unlock(&b->lock_aux);
  }
}

float arr1[N];
float arr2[N];

static inline int min(int x, int y) { return x < y ? x : y; }

void calor(float *in, int lo, int hi, float *out)
{
	int i;
	for (i = lo; i < hi; i++) {
		int m = in[i];
		int l = i > 0   ? in[i-1] : m;
		int r = i < N-1 ? in[i+1] : m;
		out[i] = m + (l - m)/1000.0 + (r - m)/1000.0;
	}
}

static inline int cut(int n, int i, int m)
{
	return i * (n/m) + min(i, n%m);
}

void * thr(void *arg)
{
	int id = arg - (void*)0;
	int lo = cut(N, id, W);
	int hi = cut(N, id+1, W);
	int i;

	for (i = 0; i < ITERS; i++) {
		calor(arr1, lo, hi, arr2);
    barrier_wait(&barrier, id);
		calor(arr2, lo, hi, arr1);
    barrier_wait(&barrier, id);
	}
}

int main()
{
	pthread_t w[W];
	float f;
	int i;
  barrier_init(&barrier);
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