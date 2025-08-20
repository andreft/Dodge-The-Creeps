extends RigidBody2D

## DETERMINAR LA VELOCIDAD VARIABLE DEL ENEMIGO
export (int) var min_speed
export (int) var max_speed

## SELECCIONAR EL TIPO DE ANIMO DEL MALO
var Tipo_Malo= ["Malo_1", "Malo_2", "Malo_3"]

## ANIMAR EL ENEMIGO
func _ready():
	var Tipo_Malo = $AnimatedSprite.frames.get_animation_names()
	$AnimatedSprite.animation = Tipo_Malo[randi() % Tipo_Malo.size()]

## DETECTAR SI EL ENEMIGO SALIO DE LA PANTALLA Y ELIMINAR EL RECURSO VISUAL
func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
