Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Calcular fahrenheit";
		Escribir "2. Registro de conversiones";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				celsius <- Pedir_temperatura;
				fahrenheit <- Convertir_fahrenheit(celsius);
				Mostrar_resultado(celsius, fahrenheit);
				
				Escribir "¡Conversion registrada con éxito!";
				Esperar Tecla
			2:
				Si aun_no_hay_nada = "" Entonces
					Escribir "nada todavia";
					Esperar Tecla
				SiNo
					Escribir "===== LISTA DE TEMPERATURAS REGISTRADAS =====";
					Escribir lista_producto;
					Esperar Tecla
				FinSi
			3:
				Escribir "Saliendo del programa"
				
			De Otro Modo:
				Escribir "opcion no valida intente nuevamente"
		FinSegun
	Hasta Que opcion_ = 3
FinFuncion

Funcion celsius <- Pedir_temperatura
    Definir celsius, lista Como Real;
	Definir contador Como Entero;
	Dimension lista[1]
	
	Para contador <- 1 Hasta 1 Hacer
		Escribir "Ingrese la temperatura en Celsius: ";
		Leer celsius;
		lista[contador] <- celsius
	FinPara
FinFuncion

Funcion fahrenheit <- Convertir_fahrenheit(celsius)
    Definir fahrenheit Como Real;
    fahrenheit <- (celsius * 9/5) + 32;
FinFuncion

SubProceso Mostrar_resultado(celsius, fahrenheit)
	
    Escribir celsius, " °C equivalen a ", fahrenheit, " °F";
	
FinSubProceso

Algoritmo Convertir_temperatura
	menu
FinAlgoritmo
