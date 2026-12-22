extends Node

const MalhaEsportiva = preload("res://Scripts/growside/sportscar_mesh.gd")

func _ready() -> void:
	call_deferred("_aplicar_visual")

func _aplicar_visual() -> void:
	var carro := get_parent()
	if carro == null or carro.has_node("AeroOriginal"):
		return
	var cor := Color(0.82, 0.12, 0.12)
	var modelo := str(carro.get("model_hash"))
	if carro.has_meta("accent_color"):
		cor = Color.html(str(carro.get_meta("accent_color")))
	if modelo == "taxi":
		cor = Color(0.95, 0.65, 0.05)
	elif modelo == "police":
		cor = Color(0.10, 0.25, 0.80)
	var pintura := StandardMaterial3D.new()
	pintura.albedo_color = Color(0.20, 0.23, 0.29)
	if modelo == "taxi":
		pintura.albedo_color = Color(0.65, 0.45, 0.08)
	elif modelo == "police":
		pintura.albedo_color = Color(0.08, 0.12, 0.22)
	elif modelo == "hatchback":
		pintura.albedo_color = Color(0.25, 0.35, 0.42)
	pintura.metallic = 0.15
	pintura.roughness = 0.45
	pintura.emission_enabled = true
	pintura.emission = Color(0.035, 0.04, 0.05)
	pintura.cull_mode = BaseMaterial3D.CULL_DISABLED
	var acento := StandardMaterial3D.new()
	acento.albedo_color = cor
	acento.metallic = 0.55
	acento.roughness = 0.25
	var escuro := StandardMaterial3D.new()
	escuro.albedo_color = Color(0.06, 0.07, 0.09)
	escuro.metallic = 0.25
	escuro.roughness = 0.35
	var vidro := StandardMaterial3D.new()
	vidro.albedo_color = Color(0.025, 0.045, 0.065)
	vidro.metallic = 0.35
	vidro.roughness = 0.18
	vidro.cull_mode = BaseMaterial3D.CULL_DISABLED
	var roda := StandardMaterial3D.new()
	roda.albedo_color = Color(0.08, 0.09, 0.11)
	roda.metallic = 0.8
	roda.roughness = 0.28
	var farol := StandardMaterial3D.new()
	farol.albedo_color = Color(0.80, 0.85, 0.90)
	farol.emission_enabled = true
	farol.emission = Color(0.25, 0.28, 0.32)
	var vermelho := StandardMaterial3D.new()
	vermelho.albedo_color = Color(0.65, 0.03, 0.03)
	vermelho.emission_enabled = true
	vermelho.emission = Color(0.20, 0.01, 0.01)
	var azul := StandardMaterial3D.new()
	azul.albedo_color = Color(0.05, 0.20, 0.80)
	azul.emission_enabled = true
	azul.emission = Color(0.01, 0.05, 0.25)
	var corpo_original := carro.get_node_or_null("car_taxi") as MeshInstance3D
	if corpo_original != null:
		corpo_original.visible = false
	var corpo := MeshInstance3D.new()
	corpo.name = "CorpoLowPoly"
	corpo.mesh = MalhaEsportiva.corpo_modelo(modelo, pintura)
	carro.add_child(corpo)
	var cabine := MeshInstance3D.new()
	cabine.name = "CabineLowPoly"
	cabine.mesh = MalhaEsportiva.cabine_modelo(modelo, vidro)
	carro.add_child(cabine)
	for nome_roda in ["wheal0", "wheal1", "wheal2", "wheal3"]:
		var conjunto := carro.get_node_or_null(nome_roda)
		if conjunto == null:
			continue
		for filho in conjunto.get_children():
			var mesh_filho := filho as MeshInstance3D
			if mesh_filho != null:
				mesh_filho.material_override = roda
	var interior := Node3D.new()
	interior.name = "InteriorSolido"
	carro.add_child(interior)
	_caixa(interior, "BancoMotorista", Vector3(0.42, 0.45, 0.42), Vector3(-0.38, 0.72, 0.25), escuro)
	_caixa(interior, "BancoPassageiro", Vector3(0.42, 0.45, 0.42), Vector3(0.38, 0.72, 0.25), escuro)
	_caixa(interior, "BancoTraseiro", Vector3(1.10, 0.35, 0.35), Vector3(0.0, 0.65, 0.85), escuro)
	_caixa(interior, "Painel", Vector3(1.35, 0.18, 0.25), Vector3(0.0, 0.78, -0.55), escuro)
	var detalhes := Node3D.new()
	detalhes.name = "DetalhesExternos"
	carro.add_child(detalhes)
	if modelo == "sport":
		_caixa(detalhes, "EntradaCapô", Vector3(0.35, 0.08, 0.30), Vector3(0.0, 0.76, -0.95), escuro)
	_caixa(detalhes, "GradeFrontal", Vector3(0.85, 0.16, 0.05), Vector3(0.0, 0.40, -2.07), escuro)
	_caixa(detalhes, "EspelhoDireito", Vector3(0.22, 0.12, 0.16), Vector3(1.02, 0.82, -0.45), pintura)
	_caixa(detalhes, "EspelhoEsquerdo", Vector3(0.22, 0.12, 0.16), Vector3(-1.02, 0.82, -0.45), pintura)
	_caixa(detalhes, "LanternaDireita", Vector3(0.38, 0.08, 0.04), Vector3(0.55, 0.52, 1.98), vermelho)
	_caixa(detalhes, "LanternaEsquerda", Vector3(0.38, 0.08, 0.04), Vector3(-0.55, 0.52, 1.98), vermelho)
	if modelo == "taxi":
		_caixa(detalhes, "PlacaTaxi", Vector3(0.55, 0.18, 0.25), Vector3(0.0, 1.28, 0.15), acento)
	elif modelo == "police":
		_caixa(detalhes, "BarraPolicialAzul", Vector3(0.42, 0.12, 0.22), Vector3(-0.25, 1.25, 0.15), azul)
		_caixa(detalhes, "BarraPolicialVermelha", Vector3(0.42, 0.12, 0.22), Vector3(0.25, 1.25, 0.15), vermelho)
	elif modelo == "stationwagon":
		_caixa(detalhes, "Bagageiro", Vector3(1.20, 0.08, 0.85), Vector3(0.0, 1.28, 0.65), escuro)
	elif modelo == "hatchback":
		_caixa(detalhes, "AleronHatch", Vector3(1.15, 0.06, 0.20), Vector3(0.0, 0.82, 1.45), acento)
	var aero := Node3D.new()
	aero.name = "AeroOriginal"
	carro.add_child(aero)
	if modelo == "sport":
		_caixa(aero, "Splitter", Vector3(1.65, 0.06, 0.22), Vector3(0.0, 0.18, -2.02), escuro)
		_caixa(aero, "Asa", Vector3(1.70, 0.08, 0.32), Vector3(0.0, 0.95, 1.78), acento)
		_caixa(aero, "SuporteDireito", Vector3(0.08, 0.35, 0.10), Vector3(0.68, 0.68, 1.72), escuro)
		_caixa(aero, "SuporteEsquerdo", Vector3(0.08, 0.35, 0.10), Vector3(-0.68, 0.68, 1.72), escuro)
		_caixa(aero, "SaiaDireita", Vector3(0.10, 0.08, 2.40), Vector3(1.0, 0.22, 0.0), escuro)
		_caixa(aero, "SaiaEsquerda", Vector3(0.10, 0.08, 2.40), Vector3(-1.0, 0.22, 0.0), escuro)
		_caixa(aero, "FaixaCapô", Vector3(0.16, 0.025, 1.15), Vector3(0.0, 0.79, -1.10), acento)
		_caixa(aero, "FarolDireito", Vector3(0.38, 0.06, 0.04), Vector3(0.55, 0.52, -2.08), farol)
		_caixa(aero, "FarolEsquerdo", Vector3(0.38, 0.06, 0.04), Vector3(-0.55, 0.52, -2.08), farol)
	else:
		_caixa(aero, "ParaChoqueFrente", Vector3(1.65, 0.14, 0.20), Vector3(0.0, 0.30, -2.0), escuro)
		_caixa(aero, "ParaChoqueTraseiro", Vector3(1.55, 0.14, 0.20), Vector3(0.0, 0.30, 1.90), escuro)
		_caixa(aero, "FarolDireito", Vector3(0.38, 0.06, 0.04), Vector3(0.55, 0.52, -2.08), farol)
		_caixa(aero, "FarolEsquerdo", Vector3(0.38, 0.06, 0.04), Vector3(-0.55, 0.52, -2.08), farol)

func _caixa(parent: Node3D, nome: String, tamanho: Vector3, posicao: Vector3, material: StandardMaterial3D) -> void:
	var mesh := BoxMesh.new()
	mesh.size = tamanho
	var instancia := MeshInstance3D.new()
	instancia.name = nome
	instancia.mesh = mesh
	instancia.material_override = material
	instancia.position = posicao
	parent.add_child(instancia)
