extends Node3D
class_name CityTextureApplicator

## Aplica materiais PBR às meshes da cidade em runtime (fallback sem DCC).
## Isso garante que modelos da cidade/interiores tenham textura visivel.

const MATERIAL_POR_TIPO := {
	"road": "res://materials/city/asphalt.tres",
	"street": "res://materials/city/asphalt.tres",
	"sidewalk": "res://materials/city/sidewalk.tres",
	"base": "res://materials/city/sidewalk.tres",
	"building": "res://materials/city/brick.tres",
	"predio": "res://materials/city/concrete.tres",
	"casa": "res://materials/city/brick.tres",
	"loja": "res://materials/city/concrete.tres",
	"oficina": "res://materials/city/metal.tres",
	"posto": "res://materials/city/concrete.tres",
	"delegacia": "res://materials/city/concrete.tres",
	"roof": "res://materials/city/roof_tiles.tres",
	"watertower": "res://materials/city/metal.tres",
	"dumpster": "res://materials/city/metal.tres",
	"trash": "res://materials/city/metal.tres",
	"box": "res://materials/city/wood_floor.tres",
	"bench": "res://materials/city/wood_floor.tres",
	"fence": "res://materials/city/wood_floor.tres",
	"bush": "res://materials/city/dirt.tres",
	"ground": "res://materials/city/dirt.tres",
	"cone": "res://materials/city/metal.tres",
	"barrel": "res://materials/city/metal.tres",
	"barril": "res://materials/city/metal.tres",
}

func _ready() -> void:
	call_deferred("_aplicar_na_cena")

func _aplicar_na_cena() -> void:
	var raiz: Node = get_tree().current_scene
	if raiz == null:
		raiz = get_parent()
	if raiz:
		aplicar(raiz)

func aplicar(raiz: Node) -> void:
	var mats: Dictionary = {}
	for k in MATERIAL_POR_TIPO.keys():
		var p: String = MATERIAL_POR_TIPO[k]
		if ResourceLoader.exists(p):
			mats[k] = load(p)
	_aplicar_recursivo(raiz, mats)

func _aplicar_recursivo(no: Node, mats: Dictionary) -> void:
	if no is MeshInstance3D:
		_aplicar_mesh(no as MeshInstance3D, mats)
	for c in no.get_children():
		_aplicar_recursivo(c, mats)

func _aplicar_mesh(mi: MeshInstance3D, mats: Dictionary) -> void:
	# sem mesh não há superfícies para material
	if mi.mesh == null or mi.mesh.get_surface_count() == 0:
		return
	# não sobrescreve se já tem material override explícito
	if mi.get_surface_override_material(0) != null:
		return
	var nome: String = (str(mi.name) + " " + (str(mi.get_parent().name) if mi.get_parent() else "")).to_lower()
	var mat: Material = null
	# prioridade por palavras mais específicas
	for chave in ["road","street","sidewalk","base","watertower","dumpster","trash","box","bench","bush","cone","barrel","barril","oficina","posto","delegacia","roof","predio","casa","loja","building","ground","fence"]:
		if nome.find(chave) != -1 and mats.has(chave):
			mat = mats[chave]
			break
	if mat == null:
		return
	var surfaces := 1
	if mi.mesh:
		surfaces = max(1, mi.mesh.get_surface_count())
	for i in range(surfaces):
		if mi.get_surface_override_material(i) == null:
			mi.set_surface_override_material(i, mat)
