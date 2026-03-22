@echo off
echo Compiling...
gcc -O2 -fopenmp array1_seq.c -o array1_seq.exe
gcc -O2 -fopenmp array1_par_outer.c -o array1_par_outer.exe
gcc -O2 -fopenmp array1_par_inner.c -o array1_par_inner.exe
gcc -O2 -fopenmp array1_par_collapse.c -o array1_par_collapse.exe

echo.
echo === Sequential Execution ===
array1_seq.exe

echo.
echo === Parallel Outer Loop ===
set OMP_SCHEDULE=static
echo [Schedule: static]
array1_par_outer.exe
set OMP_SCHEDULE=dynamic
echo [Schedule: dynamic]
array1_par_outer.exe
set OMP_SCHEDULE=guided
echo [Schedule: guided]
array1_par_outer.exe

echo.
echo === Parallel Inner Loop ===
set OMP_SCHEDULE=static
echo [Schedule: static]
array1_par_inner.exe
set OMP_SCHEDULE=dynamic
echo [Schedule: dynamic]
array1_par_inner.exe
set OMP_SCHEDULE=guided
echo [Schedule: guided]
array1_par_inner.exe

echo.
echo === Parallel Collapse ===
set OMP_SCHEDULE=static
echo [Schedule: static]
array1_par_collapse.exe
set OMP_SCHEDULE=dynamic
echo [Schedule: dynamic]
array1_par_collapse.exe
set OMP_SCHEDULE=guided
echo [Schedule: guided]
array1_par_collapse.exe
