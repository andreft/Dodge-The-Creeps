extends CanvasLayer

## INICIAR LA SEÑAL DEL JUEGO
signal start_game

## MOSTRAR MENSAJE EN PANTALLA DE INICIO DEL JUEGO
func MOSTRAR_MENSAJE(texto):
	### MOSTRAR ITEMS DEL MENSAJE
	$Control_Mensaje/Control_Titulo_Banner.show()
	$Control_Mensaje/Control_Estrellas.show()
	$Control_Mensaje/Control_Contenedor.show()
	### MOSTRAR EL MENSAJE QUE RECIBE
	$Control_Mensaje/Control_Contenedor/Mensaje.text = texto
	### EJECUTAR EL TEMPORIZADOR PARA QUITAR LA VISTA DEL MENSAJE	
	$Control_Tiempo/Timer_Mensaje.start()

## MOSTRAR MENSAJE DE GAME OVER
func MOSTRAR_MENSAJE_GAME_OVER():
	$Control_Puntos.hide()
	MOSTRAR_MENSAJE("Game Over \n ¡Muy Lento!")
	yield($Control_Tiempo/Timer_Mensaje, "timeout")
	MOSTRAR_MENSAJE_REPETIR_JUEGO("Acaso quieres repetir, \n los Creeps te esperan.")
	yield(get_tree().create_timer(1), "timeout")
	$Control_Botones_Main.visible = true
	$Control_Botones_Main/Boton_Play_Game.show()
	$Control_Botones_Main/Boton_Play_Game.grab_focus()
	$Control_Botones_Main/Boton_Exit_Game.show()

### MOSTRAR MENSAJE DE REPETIR EL NIVEL CON MENSAJE Y BOTONES VISIBLES
func MOSTRAR_MENSAJE_REPETIR_JUEGO(texto):
	### MOSTRAR ITEMS DEL MENSAJE
	$Control_Mensaje/Control_Titulo_Banner.show()
	$Control_Mensaje/Control_Estrellas.show()
	$Control_Mensaje/Control_Contenedor.show()
	### MOSTRAR EL MENSAJE QUE RECIBE
	$Control_Mensaje/Control_Contenedor/Mensaje.text = texto
	### EJECUTAR EL TEMPORIZADOR PARA QUITAR LA VISTA DEL MENSAJE	
	
## MOSTRAR PUNTOS EN PANTALLA
func ACTUALIZAR_PUNTOS(score):
	$Control_Puntos/Score.text = str(score)
	if score == 1:
		$Control_Puntos.show()

## TIEMPO DE EJECUCCION DEL MENSAJE
func _on_Timer_timeout():
	$Control_Mensaje/Control_Contenedor.hide()
	$Control_Mensaje/Control_Titulo_Banner.hide()
	$Control_Mensaje/Control_Estrellas.hide()
	pass # Replace with function body.

## INICIAR EL JUEGO Y SER VISIBLE EL BOTON
func _on_Boton_Play_Game_pressed():
	$Control_Botones_Main/Boton_Play_Game.hide()
	$Control_Botones_Main/Boton_Exit_Game.hide()
	$Control_Botones_Main.visible = false
	emit_signal("start_game")
	pass # Replace with function body.

### BOTON PARA CONFIRMAR SI DESEA SALIR DEL JUEGO
func _on_Boton_Exit_Game_pressed():
	### BOTON VISIBLE
	$Control_Botones_Main/Boton_Exit_Game2.show()
	$Control_Botones_Main/Boton_Exit_Game2.grab_focus()
	### BOTON QUE SE OCULTA
	$Control_Botones_Main/Boton_Exit_Game.hide()
	## MOSTRAR ITEMS DEL MENSAJE
	$Control_Mensaje/Control_Titulo_Banner.show()
	$Control_Mensaje/Control_Estrellas.show()
	$Control_Mensaje/Control_Contenedor.show()
	### MOSTRAR EL MENSAJE QUE RECIBE
	$Control_Mensaje/Control_Contenedor/Mensaje.text = "¿Deseas salir del juego?"
	### CAMBIAR LABEL DEL BOTON
	$Control_Botones_Main/Boton_Exit_Game2.text = "Sí, Salir"
	$Control_Botones_Main/Boton_Play_Game.text = "Jugar"
	pass # Replace with function body.

### ACCION DEL BOTON PARA CERRAR EL JUEGO DEL TODO
func _on_Boton_Exit_Game2_pressed():
	get_tree().quit()
	pass # Replace with function body.

### METODO DE PARA DETECTAR TECLA, SI ES (A O 2) INICIA EL JUEGO PERO SI ES (B O 3) CIERRA EL JUEGO DEL TODO
func _input(event):
	### SI LA VISTA DE BOTONES ES VISIBLE PERMITE PRESIONAR EL BOTON DEL CONTROL.
	if $Control_Botones_Main.visible == true:
		### SI ES EL BOTON A O 2 INICIA EL JUEGO Y DESACTIVA LA FUNCION DEL CONTROL PARA MAS CONTROL DEL JUEGO
		if Input.is_action_pressed("ui_accept"):
			
			if $Control_Botones_Main/Boton_Play_Game.pressed == true:
				
				print("PRESIONO EL BOTON DE PLAY DESDE LA FUNCION DEL MISMO BOTON")
				pass
			
			elif $Control_Botones_Main/Boton_Exit_Game.pressed == true:
				
				print("PRESIONO SALIR DESDE EL BOTON DE SALIR")
			
		### SI EL BOTON ES B O 3, SALDRA DEL JUEGO DEL TODO
		if Input.is_action_pressed("ui_end"):
			get_tree().quit()
	pass # Replace with function body.


