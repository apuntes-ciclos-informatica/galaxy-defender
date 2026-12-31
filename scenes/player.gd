extends CharacterBody2D

# Velocidad de movimiento de la nave
@export var speed: float = 300.0

func _physics_process(_delta: float) -> void:

	# Obtener la dirección de movimiento
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
        "ui_down"
	)

	# Calcular la velocidad
	velocity = direction * speed

	# Aplicar el movimiento
	move_and_slide()

	# Obtener el tamaño de la pantalla
	var screen_size = get_viewport_rect().size

	# Limitar la posición de la nave
	position.x = clampf(position.x, 20.0, screen_size.x - 20.0)
	position.y = clampf(position.y, 27.0, screen_size.y - 27.0)
