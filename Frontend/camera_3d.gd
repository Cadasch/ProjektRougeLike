extends Camera3D

@export var target: Node3D
@export var smooth_speed: float = 5.0

var offset: Vector3

func _ready() -> void:
	if target:
		# Speichert den genauen Abstand, den du im Editor manuell eingestellt hast!
		offset = global_position - target.global_position

func _physics_process(delta: float) -> void:
	if target:
		# Gleitet geschmeidig hinterher
		var target_position = target.global_position + offset
		global_position = global_position.lerp(target_position, smooth_speed * delta)
