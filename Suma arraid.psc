Funcion suma <- Pedir_numeros
    Definir contador, num, lista Como Entero;
    Definir suma Como Entero;
    suma <- 0
    Dimension lista[5]
	
    Para contador <- 1 Hasta 5 Con Paso 1 Hacer
		Limpiar Pantalla
        Escribir "Ingrese el número ", contador, ": ";
        Leer num;
        suma <- suma + num;
		Lista[contador] <- num;
    FinPara
FinFuncion

Funcion resultado <- resultado_suma(suma)
    Definir resultado Como Entero;
    resultado <- suma;
FinFuncion

SubProceso Mostrar_resultado(resultado)
    
    Escribir "La suma de los 5 números es: ", resultado;
	
FinSubProceso

Algoritmo Suma_5_numeros
    Definir suma, resultado Como Entero;
    suma <- Pedir_numeros;
    resultado <- resultado_suma(suma);
    Mostrar_resultado(resultado);
FinAlgoritmo
