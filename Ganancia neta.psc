Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Ingresar datos";
		Escribir "2. Registro de ganancias";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				Definir ingresos, gastos, ganancia Como Real
				
				ingresos <- Pedir_ingresos;
				gastos <- Pedir_gastos;
				ganancia <- Resultado_ganancia(ingresos, gastos);
				Mostrar_resultado(ganancia);
				Escribir "¡ganancia neta registrada con éxito!";
				Esperar Tecla;
			2:
				Si aun_no_hay_nada = "" Entonces
					Escribir "nada todavia";
					Esperar Tecla
				SiNo
					Escribir "===== LISTA DE VENTAS REGISTRADAS =====";
					Escribir lista_producto;
					Esperar Tecla
				FinSi
			3:
				Escribir "Saliendo del programa"
				
			De Otro Modo:
				Escribir "opcion no valida intente nuevamente"
				Esperar Tecla;
		FinSegun
	Hasta Que opcion_ = 3
FinFuncion

Funcion ingresos <- Pedir_ingresos
    Definir ingresos, lista Como Real;
	Definir contador Como Entero;
	Dimension lista[1]
	
	Para contador <- 1 Hasta 1 Hacer
		Escribir "Ingrese los ingresos: ";
		Leer ingresos;
		lista[contador] <- ingresos;
	FinPara
FinFuncion

Funcion gastos <- Pedir_gastos
    Definir gastos Como Real;
    Escribir "Ingrese los gastos: ";
    Leer gastos;
FinFuncion

Funcion ganancia <- Resultado_ganancia(ingresos, gastos)
    Definir ganancia Como Real;
    ganancia <- ingresos - gastos;
FinFuncion

SubProceso Mostrar_resultado(ganancia)
    
    Escribir "La ganancia neta es de: $", ganancia
	
FinSubProceso

Algoritmo Ganancia_neta
    menu
FinAlgoritmo