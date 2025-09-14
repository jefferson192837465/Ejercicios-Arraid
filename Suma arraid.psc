Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Ingresar datos";
		Escribir "2. Registro de sumas";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				Definir suma, resultado Como Entero;
				suma <- Pedir_numeros;
				resultado <- resultado_suma(suma);
				Mostrar_resultado(resultado);
				
				Escribir "¡Suma registrada con éxito!";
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
				Escribir "Saliendo del programa";
				
			De Otro Modo:
				Escribir "opcion no valida intente nuevamente";
				Esperar Tecla;
		FinSegun
	Hasta Que opcion_ = 3
FinFuncion

Funcion suma <- Pedir_numeros
    Definir contador, num, lista Como Entero;
    Definir suma Como Entero;
    suma <- 0
    Dimension lista[5]
	
    Para contador <- 1 Hasta 5 Con Paso 1 Hacer
		Limpiar Pantalla;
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
    menu;
FinAlgoritmo
