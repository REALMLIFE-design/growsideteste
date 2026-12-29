extends Node
## Animacoes procedurais leves do mundo (Track A).
##
## Melhores praticas aplicadas:
##  - _physics_process (movimento fixo, sem jitter em relacao ao physics server)
##  - lerp suave (sem atribuição direta que causa pulo)
##  - seed por caminho do node (estavel entre execucoes, nao depende de instance_id)
##  - nunca mexe em corpos fisicos (CharacterBody3D / VehicleBody3D / RigidBody3D)
##
## Efeitos:
##  - arvores/arbustos: balanco de vento (eixo X/Z, fase por node)
##  - placas/sinais: oscilacao leve
##  - cones/lixos: bob vertical
##  - postes/lampadas: flicker de luz (OmniLight3D filhas)
##  - ventiladores: giro contínuo
##  - npcs/civis: flutuacao respirando (sobre posicao Y)
##  - veiculos estacionados (modelos visuais): suspensao leve

var _tempo := 0.0

func _physics_process(delta: float) -> void:
	_tempo += delta
	var cena := get_tree().current_scene
	if cena == null:
		return
	_animar(cena, delta)

func _seed(no: Node) -> float:
	# seed deterministica pelo caminho do node (nao muda entre execucoes)
	var path := no.get_path()
	var path_str := str(path)
	var hash := 0
	for i in range(path_str.length()):
		hash = (hash * 31 + path_str.unicode_at(i)) % 1000
	return float(hash) * 0.01

func _eh_fisico(no: Node) -> bool:
	return no is CharacterBody3D or no is VehicleBody3D or no is RigidBody3D

func _animar(no: Node, delta: float) -> void:
	if no is Node3D:
		var n3 := no as Node3D
		var n := n3.name.to_lower()
		if _eh_fisico(no):
			# corpos fisicos nao sao animados aqui (evita brigar com o motor de fisica)
			pass
		elif n.find("tree") != -1 or n.find("arvore") != -1 or n.find("bush") != -1 or n.find("plant") != -1:
			var s := _seed(no)
			var sway := sin(_tempo * 1.2 + s) * 0.03
			var sway2 := cos(_tempo * 0.9 + s) * 0.015
			n3.rotation.x = lerpf(n3.rotation.x, sway2, delta * 6.0)
			n3.rotation.z = lerpf(n3.rotation.z, sway, delta * 6.0)
		elif n.find("sign") != -1 or n.find("placa") != -1 or n.find("road_sign") != -1:
			var s := _seed(no)
			var alvo := sin(_tempo * 1.6 + s) * 0.015
			n3.rotation.z = lerpf(n3.rotation.z, alvo, delta * 6.0)
		elif n.find("cone") != -1 or n.find("trash_can") != -1:
			var s := _seed(no)
			var alvo_y := absf(sin(_tempo * 2.0 + s)) * 0.01
			n3.position.y = lerpf(n3.position.y, alvo_y, delta * 6.0)
		elif n.find("street_lamp") != -1 or n.find("poste") != -1 or n.find("lamp") != -1 or n.find("lantern") != -1:
			for child in no.get_children():
				if child is OmniLight3D:
					var s := _seed(no)
					var alvo_e := 1.2 + sin(_tempo * 3.0 + s) * 0.08
					(child as OmniLight3D).light_energy = lerpf((child as OmniLight3D).light_energy, alvo_e, delta * 8.0)
		elif n.find("fan") != -1 or n.find("ventilador") != -1 or n.find("helice") != -1:
			n3.rotate_y(delta * 4.0)
		elif n.find("npc") != -1 or n.find("pedestre") != -1 or n.find("civil") != -1:
			var s := _seed(no)
			var alvo_y := sin(_tempo * 2.0 + s) * 0.0005
			n3.position.y = lerpf(n3.position.y, alvo_y, delta * 4.0)
		elif n.find("carro") != -1 or n.find("moto") != -1 or n.find("vehicle") != -1 or n.find("veiculo") != -1:
			# apenas modelos visuais estacionados (nao VehicleBody3D)
			var s := _seed(no)
			var alvo_z := sin(_tempo * 1.3 + s) * 0.002
			n3.rotation.z = lerpf(n3.rotation.z, alvo_z, delta * 4.0)
	for c in no.get_children():
		_animar(c, delta)
