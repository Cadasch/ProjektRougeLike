extends Camera3D

@export var target: Node3D
@export var smooth_speed: float = 5.0
@export var mouse_offset_strength: float = 2.0 # Wie stark die Kamera der Maus folgt

var offset: Vector3

func _ready() -> void:
	if target:
		offset = global_position - target.global_position

func _physics_process(delta: float) -> void:
	if not target:
		return

	# 1. Bildschirmmitte und Mausposition ermitteln
	var viewport_size = get_viewport().get_visible_rect().size
	var mouse_pos = get_viewport().get_mouse_position()
	
	# Errechnet den Abstand der Maus von der Bildschirmmitte (-1.0 bis 1.0)
	var dir_to_mouse = (mouse_pos - (viewport_size / 2.0)) / (viewport_size / 2.0)
	
	# Verschiebung in der 3D-Welt (X und Z)
	var mouse_world_offset = Vector3(dir_to_mouse.x, 0, dir_to_mouse.y) * mouse_offset_strength

	# 2. Wunschposition berechnen (Spielerposition + Kamera-Abstand + Maus-Verschiebung)
	var target_position = target.global_position + offset + mouse_world_offset

	# 3. Kamera geschmeidig hinbewegen
	global_position = global_position.lerp(target_position, smooth_speed * delta)
