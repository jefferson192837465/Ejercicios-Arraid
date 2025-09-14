Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "Elija una opcion";
		Escribir "1. Registrar edades";
		Escribir "2. Registro de edades";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				Definir año_act, mes_act, dia_act Como Entero;
				Definir edad1, edad2, edad3 Como Entero;
				
				Fecha_actual(año_act, mes_act, dia_act);
				
				edad1 <- primera_persona(año_act, mes_act, dia_act);
				edad2 <- segunda_persona(año_act, mes_act, dia_act);
				edad3 <- tercera_persona(año_act, mes_act, dia_act);
				
				Mostrar_resultado(edad1, edad2, edad3);
				
				Escribir "¡Edades registradas con éxito!";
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

Funcion edad <- Calcular_edad(año_nac, mes_nac, dia_nac, año_act, mes_act, dia_act)
    Definir edad Como Entero;
    
    edad <- año_act - año_nac;
    
    Si (mes_act < mes_nac) O (mes_act = mes_nac Y dia_act < dia_nac) Entonces;
        edad <- edad - 1;
    FinSi;
FinFuncion


SubProceso Fecha_actual(año_act Por Referencia, mes_act Por Referencia, dia_act Por Referencia)
    Escribir "Ingrese la fecha actual:";
    Escribir "Año: "; Leer año_act;
    Escribir "Mes: "; Leer mes_act;
    Escribir "Día: "; Leer dia_act;
FinSubProceso


Funcion edad1 <- primera_persona(año_act, mes_act, dia_act)
    Definir año_nac, mes_nac, dia_nac Como Entero;
    
    Escribir "Ingrese fecha de nacimiento de la Persona 1:";
    Escribir "Año: "; Leer año_nac;
    Escribir "Mes: "; Leer mes_nac;
    Escribir "Día: "; Leer dia_nac;
    
    edad1 <- Calcular_edad(año_nac, mes_nac, dia_nac, año_act, mes_act, dia_act);
FinFuncion


Funcion edad2 <- segunda_persona(año_act, mes_act, dia_act)
    Definir año_nac, mes_nac, dia_nac Como Entero;
    
    Escribir "Ingrese fecha de nacimiento de la Persona 2:";
    Escribir "Año: "; Leer año_nac;
    Escribir "Mes: "; Leer mes_nac;
    Escribir "Día: "; Leer dia_nac;
    
    edad2 <- Calcular_edad(año_nac, mes_nac, dia_nac, año_act, mes_act, dia_act);
FinFuncion


Funcion edad3 <- tercera_persona(año_act, mes_act, dia_act)
    Definir año_nac, mes_nac, dia_nac Como Entero;
    
    Escribir "Ingrese fecha de nacimiento de la Persona 3:";
    Escribir "Año: "; Leer año_nac;
    Escribir "Mes: "; Leer mes_nac;
    Escribir "Día: "; Leer dia_nac;
    
    edad3 <- Calcular_edad(año_nac, mes_nac, dia_nac, año_act, mes_act, dia_act);
FinFuncion


SubProceso Mostrar_resultado(edad1, edad2, edad3)
    Escribir "--------------------------------";
    Escribir "Edad de la Persona 1: ", edad1, " años";
    Escribir "Edad de la Persona 2: ", edad2, " años";
    Escribir "Edad de la Persona 3: ", edad3, " años";
    Escribir "--------------------------------";
FinSubProceso


Algoritmo Edad_tres_personas
    menu;
FinAlgoritmo
