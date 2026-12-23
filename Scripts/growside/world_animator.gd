extends Node
## Animacoes procedurais leves (Track A: never park / follow-through simples).
## - arvores/plantas: balanço de vento
## - placas/props leves: bob suave
## - luzes: flicker sutil
## - veiculos visuais/npcs: idle bob (sem mexer em corpos fisicos)

var _tempo := 0.0

func _process(delta: float) -> void:
	_tempo += delta
	var cena := get_tree().current_scene
	if cena == null:
		return
	_animar(cena)

func _animar(no: Node) -> void:
	if no is Node3D:
		var n3 := no as Node3D
		var n := n3.name.to_lower()
		# nao mexer em corpos fisicos (player/veiculos reais/npcs fisicos)
		var eh_fisico := no is CharacterBody3D or no is VehicleBody3D or no is RigidBody3D
		if n.find("tree") != -1 or n.find("arvore") != -1 or n.find("bush") != -1 or n.find("plant") != -1:
			var fase := float(no.get_instance_id() % 100) * 0.1
			var sway := sin(_tempo * 1.2 + fase) * 0.03
			var sway2 := cos(_tempo * 0.9 + fase) * 0.015
			n3.rotation.x = sway2
			n3.rotation.z = sway
		elif n.find("sign") != -1 or n.find("placa") != -1:
			var fase2 := float(no.get_instance_id() % 100) * 0.1
			n3.rotation.z = sin(_tempo * 1.6 + fase2) * 0.015
		elif n.find("cone") != -1:
			var fase3 := float(no.get_instance_id() % 100) * 0.1
			n3.position.y = 0.0 + absf(sin(_tempo * 2.0 + fase3)) * 0.01
		elif n.find("street_lamp") != -1 or n.find("poste") != -1 or n.find("lamp") != -1:
			for child in no.get_children():
				if child is OmniLight3D:
					var fase4 := float(no.get_instance_id() % 100) * 0.1
					(child as OmniLight3D).light_energy = 1.2 + sin(_tempo * 3.0 + fase4) * 0.08
		elif not eh_fisico and (n.find("fan") != -1 or n.find("ventilador") != -1 or n.find("helice") != -1):
			n3.rotate_y(delta * 3.0)
		elif not eh_fisico and (n.find("npc") != -1 or n.find("pedestre") != -1 or n.find("civil") != -1):
			var fase5 := float(no.get_instance_id() % 100) * 0.1
			n3.position.y += sin(_tempo * 2.0 + fase5) * 0.0005
		elif not eh_fisico and (n.find("carro") != -1 or n.find("moto") != -1 or n.find("vehicle") != -1):
			# so modelos visuais estacionados (nao VehicleBody3D)
			var fase6 := float(no.get_instance_id() % 100) * 0.1
			n3.rotation.z = sin(_tempo * 1.3 + fase6) * 0.002
	for c in no.get_children():
		_animar(c)
