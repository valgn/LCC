/*
Ej. 6 (Problema del Barbero, Dijkstra). Una barber´ıa tiene una sala de espera con N sillas y
un barbero. Si no hay clientes para atender, el barbero se pone a dormir. Si un cliente llega y todas
las sillas est´an ocupadas, se va. Si el barbero est´a ocupado pero hay sillas disponibles, se sienta en
una y espera a ser atendido. Si el barbero est´a dormido, despierta al barbero. El cliente y el barbero
deben ejecutar concurrentemente las funciones me_cortan() y cortando() y al terminar los dos ejecutar
concurrentemente pagando() y me_pagan().
Escriba un programa que coordine el comportamiento del barbero y los clientes y expl´ıquelo.
*/
#include <stdio.h>
#include <pthread.h>
#include <time.h>
#include <semaphore.h>
#include <unistd.h>
#include <stdlib.h>



#define CANT_SILLAS 50

int sillas = 0; 
sem_t barbero; // 0 ocupado, 1 libre
sem_t clientes;


pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
pthread_barrier_t barrier;

void me_cortan(int id){printf("Soy el cliente %d. Me estan cortando\n", id); sleep(1);}

void cortando(){printf("Soy el barber. Estoy cortando\n"); sleep(1);}

void pagando(int id){printf("Soy el cliente %d. Estoy pagando\n", id); sleep(1);}

void me_pagan(){printf("Barber: Me estan pagando\n"); sleep(1);}

void* barber_work(void* arg){
    while(1){
        // printf("Soy el barbero y estoy esperando a que vengan clientes\n");
        sem_wait(&clientes);
        pthread_mutex_lock(&lock);
        sillas--;
        pthread_mutex_unlock(&lock); //
        sem_post(&barbero);
        pthread_barrier_wait(&barrier);
        cortando();
        me_pagan();
        pthread_barrier_wait(&barrier);
    }
    return NULL;
}

void* client_bhvr(void* arg){
    int id = arg - (void*)0;
    pthread_mutex_lock(&lock);
    if(sillas == CANT_SILLAS){
        printf("No encontre silla\n");
        pthread_mutex_unlock(&lock);
        return NULL;
    }
    printf("Encontre silla, hay %d sillas\n", sillas);
    sillas++;
    pthread_mutex_unlock(&lock);
    sem_post(&clientes); //
    sem_wait(&barbero);
    pthread_barrier_wait(&barrier);
    me_cortan(id);
    pagando(id);
    pthread_barrier_wait(&barrier);

    return NULL;
}

int main(){
    pthread_t barber;
    srand(time(NULL));
    sem_init(&barbero, 0, 0);
    sem_init(&clientes, 0, 0);
    pthread_barrier_init(&barrier, NULL, 2);
    pthread_create(&barber, NULL, barber_work, NULL);
    int i = 0;
    while(i < 100){
        usleep(rand() % 300000);
        pthread_t cliente;
        pthread_create(&cliente, NULL, client_bhvr, i + (void *)0);
        pthread_detach(cliente);
        i++;
    }
    return 0;
}