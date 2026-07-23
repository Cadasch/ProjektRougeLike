extends CharacterBody3D

const SPEED = 10.0
const GRAVITY = -9.8
const MOUSE_SENSITIVITY = 0.003

@onready var spring_arm: SpringArm3D = $SpringArm3D
@onready var visual_mesh: Node3D = $char
@onready var hand_socket: Marker3D = $char/HandSocket

var equipped_item: Node3D = null
var weapon_scene = preload("res://Assets/Waffen/Weapon.glb")
var pickup_scene = preload("res://Frontend/item_pickup.tscn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	# Kamera drehen per Maus
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		spring_arm.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		spring_arm.rotation.x = clamp(spring_arm.rotation.x, deg_to_rad(-60.0), deg_to_rad(30.0))

	# Taste G: Schwert ablegen / werfen
	if event.is_action_pressed("drop_item") or Input.is_key_pressed(KEY_G):
		drop_item()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	if Input.is_action_just_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	move_and_slide()

# --- ITEM-SYSTEM ---

func equip_item() -> void:
	if equipped_item:
		drop_item()
		
	var weapon_instance = weapon_scene.instantiate()
	hand_socket.add_child(weapon_instance)
	equipped_item = weapon_instance
	print("Schwert ausgerüstet!")

func drop_item() -> void:
	if equipped_item == null:
		return
		
	equipped_item.queue_free()
	equipped_item = null
	
	var drop = pickup_scene.instantiate()
	get_parent().add_child(drop)
	drop.global_position = global_position + transform.basis.z * -1.5 + Vector3(0, 0.5, 0)
	print("Schwert abgelegt!")
