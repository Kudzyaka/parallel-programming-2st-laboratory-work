#include <stdio.h>
#include <omp.h>

#define N 10000

int a[N][N];

int main()
{
  int i, j;
  double start_time, end_time;

  start_time = omp_get_wtime();

  #pragma omp parallel for collapse(2) schedule(runtime)
  for (i = 0; i < N; i++)
    for (j = 0; j < N; j++)
      a[i][j] = i * N + j + 1;

  end_time = omp_get_wtime();
  printf("Parallel Collapse Loop execution time: %f seconds\n", end_time - start_time);

  return 0;
}
