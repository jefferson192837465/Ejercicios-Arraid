Funcion promedio <- Pedir_notas
    Definir contador Como Entero;
    Definir nota, suma, lista Como Real;
    Definir promedio Como Real;
    Dimension lista[3];
    suma <- 0;
    Para contador <- 1 Hasta 3 Con Paso 1 Hacer
        Escribir "Ingrese la nota ", contador, ": ";
        Leer nota;
        suma <- suma + nota;
		lista[contador] <- nota;
    FinPara
    
    promedio <- suma / 3;
FinFuncion

Funcion resultado <- resultado_promedio(promedio)
    Definir resultado Como Real;
    resultado <- promedio;
FinFuncion

SubProceso Mostrar_resultado(resultado)
    Escribir "________________________________";
    Escribir "El promedio de las 3 notas es: ", resultado;
FinSubProceso

Algoritmo Promedio_total
    Definir promedio, resultado Como Real;
    promedio <- Pedir_notas;
    resultado <- resultado_promedio(promedio)
    Mostrar_resultado(resultado)
FinAlgoritmo
