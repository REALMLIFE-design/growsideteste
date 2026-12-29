extends Node3D

## Carrega interiores sob demanda via InteriorStreamer.

@export var interiors: Array = []

func _ready() -> void:
	InteriorStreamer.set_parent(self)

func _process(_delta: float) -> void:
	var player := get_tree().get_first_node_in_group("Player")
	if player == null:
		return
	InteriorStreamer.update(player.global_position, interiors, self)
