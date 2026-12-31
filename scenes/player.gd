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
