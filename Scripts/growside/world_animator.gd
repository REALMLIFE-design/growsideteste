extends Node
## Animacoes procedurais leves (Track A: never park / follow-through simples).
## - arvores/plantas: balanço de vento
## - placas/props leves: bob suave
## - luzes: pulsar já vem do shader; aqui damos giro sutil em ventiladores/props

var _tempo := 0.0

func _process(delta: float) -> void:
	_tempo += delta
	var cena := get_tree().current_scene
	if cena == null:
		return
	_animar(cena)

func _animar(no: Node) -> void:
	if no is Node3D:
		var n := (no.name as String).to_lower()
		if n.find("tree") != -1 or n.find("arvore") != -1 or n.find("bush") != -1 or n.find("plant") != -1:
			var fase := float(no.get_instance_id() % 100) * 0.1
			var sway := sin(_tempo * 1.2 + fase) * 0.03
			var sway2 := cos(_tempo * 0.9 + fase) * 0.015
			(no as Node3D).rotation.x = sway2
			(no as Node3D).rotation.z = sway
		elif n.find("sign") != -1 or n.find("placa") != -1:
			var fase2 := float(no.get_instance_id() % 100) * 0.1
			(no as Node3D).rotation.z = sin(_tempo * 1.6 + fase2) * 0.015
		elif n.find("cone") != -1:
			var fase3 := float(no.get_instance_id() % 100) * 0.1
			(no as Node3D).position.y = 0.0 + absf(sin(_tempo * 2.0 + fase3)) * 0.01
	for c in no.get_children():
		_animar(c)
