Algoritmo Llenar_lista
	Definir lista, contador, n Como Entero;
	Dimension lista[5];
	
	Para contador <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "Ingrese un numero para la posicion ", contador ":"
		Leer n;
		lista[contador] <- n;
	FinPara
	
	Escribir "Los numeros en la lista son: ";
	Para contador <- 1 Hasta 5 con paso 1 hacer
		Escribir lista[contador]
	FinPara
FinAlgoritmo
