#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>
#include <semaphore.h>
#include <time.h>

sem_t tabaco, papel, fosforos, otra_vez;
int c1 = 0;
int c2 = 0;
int c3 = 0;

void agente(){
    while (1){
        printf("%d %d %d\n", c1,c2,c3);
        
        sem_wait(&otra_vez);
        int caso = random() % 3;
        if (caso != 0)
            sem_post(&fosforos);

        if (caso != 1)
            sem_post(&papel);

        if (caso != 2)
            sem_post(&tabaco);

    }
}


void fumar(int fumador){
    printf("Fumador %d: Puf! Puf! Puf!\n", fumador);
    usleep(100);
}

void *fumador1(void *arg)
{
    while (1)
    {
       // printf("fum1\n");
        sem_wait(&tabaco); 
        int der;
        sem_getvalue(&papel, &der);
        if(der == 0){
            sem_post(&tabaco);
            continue;
        }
        sem_wait(&papel);
        fumar(1);
        c1++;
        sem_post(&otra_vez);
    }
}

void *fumador2(void *arg)
{
    while (1)
    {
        //printf("fum2\n");
        sem_wait(&fosforos); 
        int der;
        sem_getvalue(&tabaco, &der);
        if(der == 0){
            sem_post(&fosforos);
           // usleep(1000);
            continue;
        }
        sem_wait(&tabaco);
        fumar(2);
        c2++;
        sem_post(&otra_vez);
    }
}
void *fumador3(void *arg)
{
    while (1)
    {
        //printf("fum3\n");
        sem_wait(&papel); 
        int der;
        sem_getvalue(&fosforos, &der);
        if(der == 0){
            sem_post(&papel);
            //usleep(1000);
            continue;
        }
        sem_wait(&fosforos);
        fumar(3);
        c3++;
        sem_post(&otra_vez);
    }
}

int main(){
    srand(time(NULL));
    pthread_t s1, s2, s3;
    sem_init(&tabaco, 0, 0);
    sem_init(&papel, 0, 0);
    sem_init(&fosforos, 0, 0);
    sem_init(&otra_vez, 0, 1);
    pthread_create(&s1, NULL, fumador1, NULL);
    pthread_create(&s2, NULL, fumador2, NULL);
    pthread_create(&s3, NULL, fumador3, NULL);
    agente();


    return 0;
}
