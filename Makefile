seq:
	gcc ./src/seq/tarefa_c.c -o ./src/seq/tarefa_c -fopenmp

omp:
	gcc ./src/omp/tarefa_c_for_simd.c -o ./src/omp/tarefa_c_for_simd -fopenmp
	gcc ./src/omp/tarefa_c_simd.c -o ./src/omp/tarefa_c_simd -fopenmp
	gcc ./src/omp/tarefa_d_ingenua.c -o ./src/omp/tarefa_d_ingenua -fopenmp
	gcc ./src/omp/tarefa_d_arrumada.c -o ./src/omp/tarefa_d_arrumada -fopenmp

run: seq omp
# 	./src/omp/tarefa_c_for_simd
# 	./src/omp/tarefa_c_simd
# 	./src/omp/tarefa_c

plot:
	python plot.py ./results.csv