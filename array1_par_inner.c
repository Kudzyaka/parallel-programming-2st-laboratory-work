#include <stdio.h>
#include <omp.h>

#define N 10000

int a[N][N];

int main()
{
  int i, j;
  double start_time, end_time;

  start_time = omp_get_wtime();

  for (i = 0; i < N; i++)
  {
    #pragma omp parallel for schedule(runtime)
    for (j = 0; j < N; j++)
      a[i][j] = i * N + j + 1;
  }

  end_time = omp_get_wtime();
  printf("Parallel Inner Loop execution time: %f seconds\n", end_time - start_time);

  return 0;
}
