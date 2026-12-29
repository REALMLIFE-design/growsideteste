extends Node3D
class_name InteriorBuilder

## Gera um interior simples e texturizado em runtime (sem Blender).
## Usado para dar "miolo" 3D aos predios da cidade.

@export var largura: float = 6.0
@export var profundidade: float = 6.0
@export var altura: float = 3.0
@export var material_piso: String = "res://materials/city/concrete.tres"
@export var material_parede: String = "res://materials/city/brick.tres"
@export var material_teto: String = "res://materials/city/concrete.tres"

# CraftingBench referenciado
@onready var crafting_bench := null  # sera instanciado abaixo

func _ready() -> void:
	_montar()
	_adicionar_bancada_carga()

func _montar() -> void:
	_add_box("Piso", Vector3(largura, 0.2, profundidade), Vector3(0, -0.1, 0), material_piso)
	_add_box("Teto", Vector3(largura, 0.2, profundidade), Vector3(0, altura, 0), material_teto)
	_add_box("ParedeNorte", Vector3(largura, altura, 0.2), Vector3(0, altura / 2.0, -profundidade / 2.0), material_parede)
	_add_box("ParedeSul", Vector3(largura, altura, 0.2), Vector3(0, altura / 2.0, profundidade / 2.0), material_parede)
	_add_box("ParedeLeste", Vector3(0.2, altura, profundidade), Vector3(largura / 2.0, altura / 2.0, 0), material_parede)
	_add_box("ParedeOeste", Vector3(0.2, altura, profundidade), Vector3(-largura / 2.0, altura / 2.0, 0), material_parede)
	var luz := OmniLight3D.new()
	luz.name = "LuzInterior"
	luz.position = Vector3(0, altura - 0.3, 0)
	luz.light_energy = 1.2
	luz.omni_range = maxf(largura, profundidade)
	add_child(luz)
	_add_props()

func _add_props() -> void:
	# Props simples para o interior não ficar vazio.
	var mat_movel := "res://materials/city/wood_floor.tres"
	var mat_metal := "res://materials/city/metal.tres"
	# balcão/mesa
	_add_box("Balcao", Vector3(minf(2.0, largura * 0.35), 0.9, 0.7), Vector3(-largura * 0.2, 0.45, -profundidade * 0.2), mat_movel)
	# prateleira
	_add_box("Prateleira", Vector3(0.4, 1.8, minf(2.0, profundidade * 0.4)), Vector3(largura * 0.35, 0.9, 0.0), mat_movel)
	# caixa/caixote
	_add_box("Caixote", Vector3(0.6, 0.6, 0.6), Vector3(largura * 0.1, 0.3, profundidade * 0.25), mat_metal)
	# luminária de mesa (detalhe)
	_add_box("MesaApoio", Vector3(0.8, 0.75, 0.8), Vector3(-largura * 0.25, 0.375, profundidade * 0.2), mat_movel)
	_spawn_furniture()

func _spawn_furniture() -> void:
	# Modelos CC0 (KayKit Furniture Bits) quando disponíveis.
	var itens := [
		["res://Models/furniture/chair_A.gltf", Vector3(-largura * 0.25, 0.0, -profundidade * 0.1), 0.0],
		["res://Models/furniture/table_medium.gltf", Vector3(0.2, 0.0, -profundidade * 0.1), 0.0],
		["res://Models/furniture/shelf_B_large.gltf", Vector3(largura * 0.35 - 0.3, 0.0, -profundidade * 0.35), 0.0],
		["res://Models/furniture/lamp_standing.gltf", Vector3(-largura * 0.35, 0.0, profundidade * 0.3), 0.0],
		["res://Models/furniture/rug_rectangle_A.gltf", Vector3(0.0, 0.01, 0.0), 0.0],
		["res://Models/furniture/cabinet_medium.gltf", Vector3(-largura * 0.35 + 0.3, 0.0, -profundidade * 0.35), 0.0],
		["res://Models/furniture/couch.gltf", Vector3(0.0, 0.0, profundidade * 0.3), 3.14159],
	]
	for item in itens:
		var path: String = item[0]
		if not ResourceLoader.exists(path):
			continue
		var scene = load(path)
		if scene == null:
			continue
		var inst = scene.instantiate()
		inst.position = item[1]
		inst.rotation.y = item[2]
		add_child(inst)
	
	# Itens de agricultura no Mercado
	_adicionar_itens_agricultura()

func _adicionar_itens_agricultura() -> void:
	# Vendedor de sementes no mercado
	var vendor_pos := Vector3(largura * 0.1, 0.5, -profundidade * 0.2)
	var vendor_caminho := "res://Scripts/growside/vendor_sementes.gd"
	
	if ResourceLoader.exists(vendor_caminho):
		var vendor_script = load(vendor_caminho)
		if vendor_script:
			var vendor_inst = vendor_script.instantiate()
			if vendor_inst is Area3D:
				vendor_inst.global_position = vendor_pos
				vendor_inst.name = "Vendor_Sementes"
				add_child(vendor_inst)
				push_warning("InteriorBuilder: Vendedor de sementes adicionado ao mercado")

func _add_box(nome: String, tamanho: Vector3, pos: Vector3, mat_path: String) -> void:
	var mi := MeshInstance3D.new()
	mi.name = nome
	var box := BoxMesh.new()
	box.size = tamanho
	mi.mesh = box
	mi.position = pos
	if ResourceLoader.exists(mat_path):
		var mat = load(mat_path)
		if mat:
			mi.set_surface_override_material(0, mat)
	add_child(mi)
	var body := StaticBody3D.new()
	body.name = nome + "Body"
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = tamanho
	col.shape = shape
	body.add_child(col)
	mi.add_child(body)

func _adicionar_bancada_carga() -> void:
	# Adiciona CraftingBench na garagem
	var caminho := "res://Scripts/growside/crafting_bench.gd"
	if not ResourceLoader.exists(caminho):
		push_warning("InteriorBuilder: CraftingBench script nao encontrado")
		return
	var cena := load(caminho)
	if cena == null:
		push_warning("InteriorBuilder: nao carregou CraftingBench script")
		return
	var inst = cena.instantiate()
	if inst is Area3D:
		# Posiciona na garagem: centro, um pouco para frente
		var pos_garagem := Vector3(0, 0, 0)  # ajuste conforme o interior
		inst.global_position = Vector3(0, 0.5, -profundidade * 0.3)
		inst.name = "CraftingBench"
		add_child(inst)
		push_warning("InteriorBuilder: CraftingBench adicionado ao interior")
