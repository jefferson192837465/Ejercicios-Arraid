Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "¿Que desea?";
		Escribir "1. comprar producto";
		Escribir "2. Registro de productos";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				precio <- Pedir_precio;
				descuento <- Pedir_descuento;
				total <- precio_total(precio, descuento);
				Escribir "¡Producto registrado con éxito!";
				Esperar Tecla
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
		FinSegun
	Hasta Que opcion_ = 3
FinFuncion

Funcion precio <- Pedir_precio
    Definir precio, lista Como Real;
	Definir contador Como Entero;
	Dimension lista[1]
	
	Para contador <- 1 hasta 1 Hacer
		Escribir "Ingrese el precio de la compra: ";
		Leer precio;
		lista[contador] <- precio;
	FinPara
FinFuncion

Funcion descuento <- Pedir_descuento
    Definir descuento Como Real;
    Escribir "Ingrese el porcentaje de descuento %: ";
    Leer descuento;
FinFuncion

Funcion total <- precio_total(precio, descuento)
    Definir monto_descuento, total Como Real;
    monto_descuento <- precio * (descuento / 100);
    total <- precio - monto_descuento;
    
    Escribir "--------------------------------";
    Escribir "Precio original: $", precio;
    Escribir "Descuento aplicado: $", monto_descuento;
    Escribir "Precio final a pagar: $", total;
    Escribir "--------------------------------";
FinFuncion

Algoritmo Compra_descuento
	menu
FinAlgoritmo