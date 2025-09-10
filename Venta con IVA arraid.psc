Funcion menu
	Definir opcion_ Como entero
	Repetir
		Limpiar Pantalla
		Escribir "------------MENU------------";
		Escribir "____________________________";
		Escribir "¿Que desea?";
		Escribir "1. Ingresar producto";
		Escribir "2. Registro de productos";
		Escribir "3. Salir";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				precio <- Pedir_precio;
				cantidad <- Pedir_cantidad;
				total <- resultado_total(precio, cantidad);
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
    Definir precio Como Real;
	Limpiar Pantalla
    Escribir "Ingrese el precio unitario: ";
    Leer precio;
FinFuncion

Funcion cantidad <- Pedir_cantidad
		Definir cantidad, contador Como Entero;
		Definir lista Como Real;
		Dimension lista[1];
		Repetir
			Para contador <- 1 Hasta 1 Hacer
				
			Escribir "Ingrese la cantidad de producto unitario(20 max): ";
			Leer cantidad;
			lista[contador] <- cantidad;
		FinPara
		Si cantidad >= 21 Entonces
			Escribir "La cantidad exede el limite, intente nuevamente";
			Esperar Tecla
		FinSi
	Hasta Que cantidad <= 20;
FinFuncion

Funcion total <- resultado_total(precio, cantidad)
    Definir subtotal, iva Como Real;
    
    subtotal <- precio * cantidad;
    iva <- subtotal * 0.19;
    total <- subtotal + iva;
    
    Escribir "--------------------------------";
    Escribir "Subtotal: $", subtotal;
    Escribir "IVA (19%): $", iva;
    Escribir "TOTAL A PAGAR: $", total;
    Escribir "--------------------------------";
FinFuncion

Algoritmo Calculo_venta
    menu
FinAlgoritmo

