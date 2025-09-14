Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Ingresar datos";
		Escribir "2. Registro de distancias";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				Definir distancia_1, tiempo_1, velocidad_1 Como Real;
				Definir distancia_2, tiempo_2, velocidad_2 Como Real;
				
				distancia_1 <- Pedir_distancia(1)
				tiempo_1 <- Pedir_tiempo(1)
				velocidad_1 <- Resultado_velocidad(distancia_1, tiempo_1)
				Mostrar_resultado(1, velocidad_1)
				Esperar Tecla
				Limpiar Pantalla
				distancia_2 <- Pedir_distancia(2)
				tiempo_2 <- Pedir_tiempo(2)
				velocidad_2 <- Resultado_velocidad(distancia_2, tiempo_2)
				Mostrar_resultado(2, velocidad_2)
				Escribir "¡Distancia de ambos vehiculos registrada con éxito!";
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

Funcion distancia <- Pedir_distancia(auto)
    Definir distancia Como Real;
    Escribir "Ingrese la distancia recorrida por el auto ", auto, " (km): "
    Leer distancia;
FinFuncion

Funcion tiempo <- Pedir_tiempo(auto)
    Definir tiempo, lista Como Real;
	Definir contador Como Entero;
	Dimension lista[1];
	
	Para contador <- 1 Hasta 1 Hacer
		Escribir "Ingrese el tiempo empleado por el Auto ", contador, " (horas): ";
		Leer tiempo;
		lista[1] <- tiempo;
	FinPara
FinFuncion

Funcion velocidad <- Resultado_velocidad(distancia, tiempo)
    Definir velocidad Como Real;
    velocidad <- distancia / tiempo;
FinFuncion

SubProceso Mostrar_resultado(car, velocidad)
    Escribir "--------------------------------";
    Escribir "La velocidad promedio del Auto ", auto, " es: ", velocidad, " km/h";
    Escribir "--------------------------------";
FinSubProceso

Algoritmo Velocidad_autos
    menu
FinAlgoritmo
