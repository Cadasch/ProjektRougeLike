extends CharacterBody3D

const SPEED = 10.0
const GRAVITY = -9.8
const MOUSE_SENSITIVITY = 0.003

@onready var spring_arm: SpringArm3D = $SpringArm3D
@onready var visual_mesh: Node3D = $char

func _ready() -> void:
	# Maus fangen und unsichtbar machen
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	# Wenn die Maus bewegt wird, drehen wir den Kamera-Arm
	if event is InputEventMouseMotion:
		# Y-Drehung (Links / Rechts)
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		# X-Drehung (Hoch / Runter am SpringArm)
		spring_arm.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		# Begrenzen, damit die Kamera nicht überkopf klappt
		spring_arm.rotation.x = clamp(spring_arm.rotation.x, deg_to_rad(-60.0), deg_to_rad(30.0))

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# WASD relativ zur Kamera-Blickrichtung!
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	# ESC-Taste zum Freigeben der Maus
	if Input.is_action_just_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	move_and_slide()
