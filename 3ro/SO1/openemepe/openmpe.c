#include <omp.h>
#include <stdio.h>

int main()
{
    int a[100000];
    #pragma omp parallel
    {
        #pragma omp for
        for (int i = 0; i < 100000; i++)
        {
            int id = omp_get_thread_num();
            a[i] = 2 * i;
            printf("id: %d a[%d] = %d\n", id , i, a[i]);
        }

    }
    return 0;
}