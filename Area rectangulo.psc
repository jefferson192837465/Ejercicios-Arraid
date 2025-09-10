Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Calcular area";
		Escribir "2. Registro de areas";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				base <- Pedir_base;
				altura <- Pedir_altura;
				area <- Calcular_area(base, altura);
				
				Escribir "¡Area registrada con éxito!";
				Esperar Tecla
			2:
				Si aun_no_hay_nada = "" Entonces
					Escribir "Todavia no hay nada agregado a esta zona";
					Esperar Tecla
				SiNo
					Escribir "===== LISTA DE AREAS REGISTRADAS =====";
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

Funcion base <- Pedir_base
    Definir base, lista Como Real;
	Definir contador Como Entero;
	Dimension lista[1]
	
	Para contador <- 1 Hasta 1 Hacer
		Escribir "Ingrese la base del rectángulo: ";
		Leer base;
		lista[contador] <- base;
	FinPara
FinFuncion

Funcion altura <- Pedir_altura
    Definir altura Como Real;
    Escribir "Ingrese la altura del rectángulo: ";
    Leer altura;
FinFuncion

Funcion area <- Calcular_area(base, altura)
    Definir area Como Real;
    area <- base * altura;
    Escribir "El área del rectángulo es: ", area;
    Escribir "--------------------------------";
FinFuncion

Algoritmo Area_rectangulo
    menu
FinAlgoritmo