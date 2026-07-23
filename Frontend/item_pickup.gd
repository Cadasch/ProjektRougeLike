extends Area3D

@export var item_id: String = "sword_01"
@export var item_name: String = "Schwert"

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		print("Drücke [E], um das ", item_name, " aufzuheben!")

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_range = false

func _unhandled_input(event: InputEvent) -> void:
	if player_in_range and event.is_action_pressed("interact"):
		var player = get_tree().get_first_node_in_group("player")
		if player and player.has_method("equip_item"):
			player.equip_item()
			queue_free() # Löscht das Item vom Boden
