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

func _ready() -> void:
	_montar()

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
