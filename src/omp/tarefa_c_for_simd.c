#include <stdio.h>
#include <stdlib.h>
#include <sys/time.h>
#include <omp.h>

double now()
{
    return omp_get_wtime();
}

void fill_vector(int vector[], int n)
{
    for (int i = 0; i < n; i++)
        vector[i] = rand();
}

double tarefa_c_for_simd(int threads, int n)
{
    int a = 13;
    int *x = (int *)malloc(sizeof(int) * n);
    int *y = (int *)malloc(sizeof(int) * n);
    int *z = (int *)malloc(sizeof(int) * n);

    fill_vector(x, n);
    fill_vector(y, n);

    struct timeval start;
    gettimeofday(&start, NULL);

    omp_set_num_threads(threads);
#pragma omp for simd
    for (int i = 0; i < n; i++)
        z[i] = a * x[i] + y[i];

    struct timeval end;
    gettimeofday(&end, NULL);

    free(x);
    free(y);
    free(z);

    return (end.tv_sec - start.tv_sec) * 1000000L +
           (end.tv_usec - start.tv_usec);
}

int main(int argc, char *argv[])
{

    if (argc != 3)
    {
        printf("usage: \n\t./tarefa_c_for_simd.exe <numero de threads> <numero de elementos>");
        return 0;
    }

    struct timeval start_total;
    gettimeofday(&start_total, NULL);

    srand(42);

    int threads = atoi(argv[0]);
    int n = atoi(argv[1]);

    double time;
    time = tarefa_c_for_simd(threads, n);

    struct timeval end_total;
    gettimeofday(&end_total, NULL);

    double time_total = (end_total.tv_sec - start_total.tv_sec) * 1000000L +
                        (end_total.tv_usec - start_total.tv_usec);
    printf("%.2f %.2f\n", time_total, time);

    return 0;
};