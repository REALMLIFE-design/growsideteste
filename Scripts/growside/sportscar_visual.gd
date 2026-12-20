extends Node

func _ready() -> void:
	call_deferred("_aplicar_visual")

func _aplicar_visual() -> void:
	var carro := get_parent()
	if carro == null or carro.has_node("AeroOriginal"):
		return
	var cor := Color(0.82, 0.12, 0.12)
	if carro.has_meta("accent_color"):
		cor = Color.html(str(carro.get_meta("accent_color")))
	var pintura := StandardMaterial3D.new()
	pintura.albedo_color = Color(0.20, 0.23, 0.29)
	pintura.metallic = 0.15
	pintura.roughness = 0.45
	pintura.emission_enabled = true
	pintura.emission = Color(0.035, 0.04, 0.05)
	var acento := StandardMaterial3D.new()
	acento.albedo_color = cor
	acento.metallic = 0.55
	acento.roughness = 0.25
	var escuro := StandardMaterial3D.new()
	escuro.albedo_color = Color(0.06, 0.07, 0.09)
	escuro.metallic = 0.25
	escuro.roughness = 0.35
	var roda := StandardMaterial3D.new()
	roda.albedo_color = Color(0.08, 0.09, 0.11)
	roda.metallic = 0.8
	roda.roughness = 0.28
	var corpo := carro.get_node_or_null("car_taxi") as MeshInstance3D
	if corpo != null:
		corpo.material_override = pintura
		corpo.scale = corpo.scale * Vector3(1.12, 0.55, 1.15)
	for nome_roda in ["wheal0", "wheal1", "wheal2", "wheal3"]:
		var conjunto := carro.get_node_or_null(nome_roda)
		if conjunto == null:
			continue
		for filho in conjunto.get_children():
			var mesh_filho := filho as MeshInstance3D
			if mesh_filho != null:
				mesh_filho.material_override = roda
	var aero := Node3D.new()
	aero.name = "AeroOriginal"
	carro.add_child(aero)
	_caixa(aero, "Splitter", Vector3(1.9, 0.07, 0.38), Vector3(0.0, 0.20, -1.72), escuro)
	_caixa(aero, "Asa", Vector3(2.0, 0.08, 0.45), Vector3(0.0, 1.05, 1.62), acento)
	_caixa(aero, "SuporteDireito", Vector3(0.08, 0.42, 0.10), Vector3(0.68, 0.78, 1.52), escuro)
	_caixa(aero, "SuporteEsquerdo", Vector3(0.08, 0.42, 0.10), Vector3(-0.68, 0.78, 1.52), escuro)
	_caixa(aero, "SaiaDireita", Vector3(0.10, 0.08, 1.75), Vector3(0.98, 0.22, 0.0), escuro)
	_caixa(aero, "SaiaEsquerda", Vector3(0.10, 0.08, 1.75), Vector3(-0.98, 0.22, 0.0), escuro)
	_caixa(aero, "FaixaCapô", Vector3(0.16, 0.025, 1.15), Vector3(0.0, 0.68, -0.45), acento)
	_caixa(aero, "FarolDireito", Vector3(0.38, 0.06, 0.04), Vector3(0.55, 0.45, -1.62), acento)
	_caixa(aero, "FarolEsquerdo", Vector3(0.38, 0.06, 0.04), Vector3(-0.55, 0.45, -1.62), acento)

func _caixa(parent: Node3D, nome: String, tamanho: Vector3, posicao: Vector3, material: StandardMaterial3D) -> void:
	var mesh := BoxMesh.new()
	mesh.size = tamanho
	var instancia := MeshInstance3D.new()
	instancia.name = nome
	instancia.mesh = mesh
	instancia.material_override = material
	instancia.position = posicao
	parent.add_child(instancia)
