#include <stdio.h>
#include <stdlib.h>
#include <omp.h>

#define N 200

int A[N][N], B[N][N], C[N][N];

void mult_paralela(int A[N][N], int B[N][N], int C[N][N])
{
    int i, j, k;

    #pragma omp parallel for shared(A, B, C) private(j, k)
    for (i = 0; i < N; i++) {
        for (k = 0; k < N; k++) {
            for (j = 0; j < N; j++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

int main()
{
    int i, j;

    for (i = 0; i < N; i++) {
        for (j = 0; j < N; j++) {
            A[i][j] = random() % 1000;
            B[i][j] = random() % 1000;
            C[i][j] = 0;
        }
    }
    
    mult_paralela(A, B, C);
    
    return 0;
}