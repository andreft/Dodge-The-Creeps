extends Area2D

##SEÑALES DE IMPACTO
signal Golpe

##VELOCIDAD DEL JUGADOR
export (int) var Speed 

##TAMAÑO DE LA VENTANA
var ScreenSize

## DETECCION DEL JUGADOR EN LA PANTALLA
func _ready():
	ScreenSize = get_viewport_rect().size
	hide()
	pass # Replace with function body.


func _process(delta):
	var Velocity = Vector2()
	
	## TECLA DE LA DERECHA
	if Input.is_action_pressed("ui_right"):
		Velocity.x += 1
		
		## TECLA DE LA IZQUIERDA
	if Input.is_action_pressed("ui_left"):
		Velocity.x -= 1
		
		## TECLA DE ARRIBA
	if Input.is_action_pressed("ui_up"):
		Velocity.y -= 1
		
		## TECLA DE ABAJO
	if Input.is_action_pressed("ui_down"):
		Velocity.y += 1
		
		## SI, SE PRESIONA ALGUNA TECLA, INICIE LA ANIMACION
	if Velocity.length() > 0:
		Velocity = Velocity.normalized() * Speed
		$AnimatedSprite.play()
		
	else:
		
		## SI, NO SE PRESIONA TECLA, DETIENE LA ANIMACION
		$AnimatedSprite.stop()
	
	## VARAIBLES DE POSICION Y VELOCIDAD CONSTANTE
	position += Velocity * delta
	position.x = clamp(position.x, 0, ScreenSize.x)
	position.y = clamp(position.y, 0, ScreenSize.y)
	
	## DETECCION DEL EJE PARA EL MOVIMIENTO LATERAL
	if Velocity.x !=0:
		$AnimatedSprite.animation = "Derecha"
		$AnimatedSprite.flip_v = false
		$AnimatedSprite.flip_h = Velocity.x < 0 
		
		## DETECCION DEL EJE PARA EL MOVIMIENTO HORIZONTAL
	elif Velocity.y !=0:
		$AnimatedSprite.animation = "Arriba"
		$AnimatedSprite.flip_v = Velocity.y > 0
		$AnimatedSprite.flip_h = false
		
		## DETECCION DEL EJE NULL, ESTADO NORMAL
	else:
		$AnimatedSprite.stop()
		$AnimatedSprite.animation = "Arriba"
	
	pass

## SI SE PRESIONAR ESTAR EL JUGAR INICIA EL JUEGO Y LA SECUENCIA DEL JUEGO
func _START_GAME(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	pass


## SI UN ENEMIGO COLICCIONA CON EL JUGADOR, EJECUTAR LO SIGUIENTE
func _on_Jugador_body_entered(body):
	hide()
	emit_signal("Golpe")
	$CollisionShape2D.set_deferred("disabled", true)
	pass # Replace with function body.
