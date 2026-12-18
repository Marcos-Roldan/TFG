extends CharacterBody2D

@export var velocidad_movimiento: float = 160.0
@export var velocidad_salto: float = -340.0
@export var gravedad: float = 980.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravedad * delta

	var direccion_x: float = Input.get_axis("ui_left", "ui_right")
	velocity.x = direccion_x * velocidad_movimiento

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = velocidad_salto

	move_and_slide()
