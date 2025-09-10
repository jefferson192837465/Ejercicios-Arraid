Funcion menu
	Definir opcion_ Como entero
	acumulador <- ""
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Calcular ventas semanales";
		Escribir "2. Registro de ventas";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				suma <- Pedir_ventas;
				total <- Calcular_total(suma);
				Mostrar_resultado(total);
				
				acumulador <- acumulador + "ventas" + Pedir_ventas + "Total" + Calcular_total(suma) + "resultado" + total + "   ";
				Escribir "¡Ventas registrada con éxito!";
				Esperar Tecla
			2:
				Si acumulador = "" Entonces
					Escribir "nada todavia";
					Esperar Tecla
				SiNo
					Escribir "===== LISTA DE VENTAS REGISTRADAS =====";
					Escribir acumulador;
					Esperar Tecla
				FinSi
			3:
				Escribir "Saliendo del programa"
				
			De Otro Modo:
				Escribir "opcion no valida intente nuevamente"
		FinSegun
	Hasta Que opcion_ = 3
FinFuncion

Funcion suma <- Pedir_ventas
    Definir contador Como Entero;
    Definir venta, suma, lista Como Real;
	Dimension lista[7]
    suma <- 0;
	
    Para contador <- 1 Hasta 7 Con Paso 1 Hacer
        Escribir "Ingrese la venta del día ", contador, ": ";
        Leer venta;
        suma <- suma + venta;
		lista[contador] <- venta;
    FinPara
FinFuncion

Funcion total <- Calcular_total(suma)
    Definir total Como Real;
    total <- suma;
FinFuncion

SubProceso Mostrar_resultado(total)
    Escribir "El total de ventas en la semana es: $", total;
FinSubProceso

Algoritmo Ventas_semanales
    Definir suma, total Como Real;
    menu
FinAlgoritmo