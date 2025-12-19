## Alunos


| Aluno | Matricula | Responsabilidades |
|-------|-----------|-------------------|
| Leonardo Antonietti Ferreira| 19103405 | execução completa do trabalho |

## Tarefas

Foram escolhidas as seguintes tarefas:

```
Tarefa C — Vetorização com simd
    

    SAXPY: y[i] = a*x[i] + y[i].
    V1: sequencial.
    V2: #pragma omp simd.
    V3: #pragma omp parallel for simd.
    Analisar ganhos e limitações.
```

```
Tarefa D — Organização de região paralela
       

    Variante ingênua: dois parallel for consecutivos.
    Variante arrumada: uma região parallel com dois for.
    Comparar overhead e tempos.     

```

## Execução 
Para executar, use o commando ```source run.sh``` no terminal. Esse comando irá criar e ativar um ambiente virtual, instalar as bibliotecas necessárias e executar o programa.

## Arquivos
**run.sh**: arquivo usado para gerenciar o ambiente de forma a garantir a plena execução do programa principal.

**Makefile**: arquivo usado para compilar e executar os programas em C. Além de executar, também, o programa python para gerar os graficos.

**results.csv**: contém todos os resultados obitidos. Coluna ```Threads```indica o número de threads usada para realizar o experimento. Coluna ```iteration``` indica a iteração (são 5 iterações para fazer a média). ```time``` india o tempo de kernel para cada experimeto, está medido em us. 