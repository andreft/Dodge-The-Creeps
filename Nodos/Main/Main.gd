extends Node2D

## TRAER EL NODO DE LOS MALOS
export (PackedScene) var Malos

## VARIABLES DEL JUEGO
var Score

## INICIAR EL JUEGO
func _ready():	
	randomize()
	$HUB/Control_Botones_Main/Boton_Play_Game.grab_focus()
	pass # Replace with function body.

### FUNCION CONSTANTE DE GODOT
func _process(delta):
	METODO_ANIMAR_FONDO_BACKGROUND()
	pass

### METODO PARA ANIMAR EL FONDO DE PANTALLA DEL NIVEL
func METODO_ANIMAR_FONDO_BACKGROUND():
	$Control_Background/Background_1.scroll_base_offset.x -= 0.0 
	$Control_Background/Background_2.scroll_base_offset.x -= 0.1 
	$Control_Background/Background_3.scroll_base_offset.x -= 0.5 
	$Control_Background/Background_4.scroll_base_offset.x -= 0.1 
	$Control_Background/Background_5.scroll_base_offset.x -= 0.1
	$Control_Background/Background_6.scroll_base_offset.x -= 0.0 
	$Control_Background/Background_7.scroll_base_offset.x -= 0.2
	pass

## INICIAR JUEGO DE NUEVO
func _on_HUB_start_game():
	Score = 0
	$Jugador._START_GAME($Control_Posicion/Position2D.position)
	$Control_Timer/Timer_Start.start()
	$HUB.ACTUALIZAR_PUNTOS(Score)
	$HUB.MOSTRAR_MENSAJE("En Sus Marcas... \n Listos... ¡¡¡Fuera!!!")
	$Control_Musica/Audio_Juego.play()
	pass



## SI EL JUGADOR RECIBE GOLPE FIN DEL JUEGO
func _on_Jugador_Golpe():
	$Control_Timer/Timer_Score.stop()
	$Control_Timer/Timer_Malos.stop()
	$HUB.MOSTRAR_MENSAJE_GAME_OVER()
	get_tree().call_group("MALOS", "queue_free")
	$Control_Musica/Audio_Juego.stop()
	$Control_Musica/Audio_Game_Over.play()
	pass


	

## METODO DE NUEVO JUEVO
func NUEVO_GAME():
	Score = 0
	$Jugador._START_GAME($Control_Posicion/Position2D.position)
	$Control_Timer/Timer_Start.start()
	$HUB.ACTUALIZAR_PUNTOS(Score)
	$HUB.MOSTRAR_MENSAJE("¡En sus marcas \n Listos... Fuera!")	
	$Control_Musica/Audio_Juego.play()
	pass

## TIEMPO PARA QUE LOS MALOS APAREZCAN
func _on_Timer_Malos_timeout():
	# Choose a random location on Path2D.
	$Control_Perimetro/Path2D/PathFollow2D.offset = randi()
	# Create a Mob instance and add it to the scene.
	var malos = Malos.instance()
	add_child(malos)
	# Set the mob's direction perpendicular to the path direction.
	var direction = $Control_Perimetro/Path2D/PathFollow2D.rotation + PI / 2
	# Set the mob's position to a random location.
	malos.position = $Control_Perimetro/Path2D/PathFollow2D.position
	# Add some randomness to the direction.
	direction += rand_range(-PI / 4, PI / 4)
	malos.rotation = direction
	# Set the velocity (speed & direction).
	malos.linear_velocity = Vector2(rand_range(malos.min_speed, malos.max_speed), 0)
	malos.linear_velocity = malos.linear_velocity.rotated(direction)

## TIEMPO, PARA ACTUALIZAR EL PUNTAJE
func _on_Timer_Score_timeout():
	Score += 1
	$HUB.ACTUALIZAR_PUNTOS(Score)
	pass # Replace with function body.

## TIEMPO PARA INICIAR LOS DEMAS TEMPORIZADORES
func _on_Timer_Start_timeout():
	$Control_Timer/Timer_Malos.start()
	$Control_Timer/Timer_Score.start()
	pass # Replace with function body.

