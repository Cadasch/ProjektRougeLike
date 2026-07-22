extends CharacterBody3D

# Geschwindigkeit und Schwerkraft
const SPEED = 10
const GRAVITY = -9.8

func _physics_process(delta: float) -> void:
	# 1. Schwerkraft anwenden, falls er in der Luft ist
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# 2. Tastatur-Eingaben abfragen (W, A, S, D)
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	# 3. Bewegung berechnen
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	# 4. Physik-Bewegung ausführen
	move_and_slide()
