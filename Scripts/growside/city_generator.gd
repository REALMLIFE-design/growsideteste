@tool
extends Node3D
## CityGenerator - Layout completo do GROWSIDE.
## Geracao em etapas (frames) para nao travar no Android.

@export var oval_radius: float = 2.8
@export var park_radius: float = 1.2
@export var oval_center_z: float = -5.0
@export var seed_value: int = 12345
@export var mobile_mode: bool = true
var _force_regenerate: bool = false
@export var force_regenerate: bool:
	get:
		return _force_regenerate
	set(value):
		_force_regenerate = value
		if value and Engine.is_editor_hint():
			_limpar_filhos()
			_rng = RandomNumberGenerator.new()
			_rng.seed = seed_value
			_houses.clear()
			_carregar_recursos()
			_gerar_sync()
			_force_regenerate = false

var _rng: RandomNumberGenerator
var _ground: PackedScene
var _road_straight: PackedScene
var _houses: Array[PackedScene] = []

# modelos pre-carregados
var _mansao_dona_sol: PackedScene
var _ponto_onibus: PackedScene
var _garagem: PackedScene
var _grade: PackedScene
var _esquina: PackedScene
var _bar: PackedScene
var _adega: PackedScene
var _mercado: PackedScene
var _cabeleireiro: PackedScene
var _brecho: PackedScene
var _posto: PackedScene
var _delegacia: PackedScene
var _lanch: PackedScene
var _oficina: PackedScene
var _conveniencia: PackedScene
var _shopping: PackedScene
var _predio: PackedScene
var _hotel: PackedScene
var _fonte: PackedScene
var _monumento: PackedScene
var _mansao: PackedScene
var _bush: PackedScene
var _bench: PackedScene
var _arvore: PackedScene

func _ready() -> void:
	if has_node("CityGenerated") or get_child_count() > 0:
		return
	_rng = RandomNumberGenerator.new()
	_rng.seed = seed_value
	_carregar_recursos()
	if Engine.is_editor_hint() or not mobile_mode:
		_gerar_sync()
	else:
		_gerar_async()

func _carregar_recursos() -> void:
	_ground = load("res://City/base.gltf") as PackedScene
	_road_straight = load("res://City/road_straight.gltf") as PackedScene
	_bush = load("res://City/bush.gltf") as PackedScene
	_bench = load("res://City/bench.gltf") as PackedScene
	_houses.clear()
	for p in ["res://Models/casinha_simples.glb", "res://Models/casinha_madeira.glb",
			  "res://Models/casinha_pequena.glb", "res://Models/casinha_popular_01.glb",
			  "res://Models/casinha_popular_02.glb", "res://Models/casinha_colorida.glb",
			  "res://Models/casinha_media.glb", "res://Models/casinha_varanda.glb"]:
		var s := load(p) as PackedScene
		if s: _houses.append(s)
	_mansao_dona_sol = load("res://Models/mansao_dona_sol.glb") as PackedScene
	_ponto_onibus = load("res://Models/ponto_onibus.glb") as PackedScene
	_garagem = load("res://Models/garagem_smokeway.glb") as PackedScene
	_grade = load("res://Models/urban_details/steel_grille.glb") as PackedScene
	_esquina = load("res://Models/esquina_banca.glb") as PackedScene
	_bar = load("res://Models/bar_sinuca.glb") as PackedScene
	_adega = load("res://Models/adega.glb") as PackedScene
	_mercado = load("res://Models/mercadinho.glb") as PackedScene
	_cabeleireiro = load("res://Models/us_imports/barbershop.glb") as PackedScene
	_brecho = load("res://Models/loja_marquise.glb") as PackedScene
	_posto = load("res://Models/posto_combustivel.glb") as PackedScene
	_delegacia = load("res://Models/us_imports/police_station.glb") as PackedScene
	_lanch = load("res://Models/us_imports/fast_food.glb") as PackedScene
	_oficina = load("res://Models/oficina_mecanica.glb") as PackedScene
	_conveniencia = load("res://Models/us_imports/convenience_store.glb") as PackedScene
	_shopping = load("res://Models/us_imports/shopping_mall.glb") as PackedScene
	_predio = load("res://Models/predio_apartamentos.glb") as PackedScene
	_hotel = load("res://Models/hotel.glb") as PackedScene
	_fonte = load("res://Models/fonte_publica.glb") as PackedScene
	_monumento = load("res://Models/monumento_fim.glb") as PackedScene
	_mansao = load("res://Models/casarao_comendador.glb") as PackedScene
	_arvore = load("res://Models/arvore_media.glb") as PackedScene

func _gerar_async() -> void:
	await get_tree().process_frame
	_gerar_quebrada()
	await get_tree().process_frame
	_gerar_base_rua_I()
	await get_tree().process_frame
	_gerar_bordas_serra()
	await get_tree().process_frame
	_gerar_transicao()
	await get_tree().process_frame
	_gerar_centro()
	await get_tree().process_frame
	_gerar_props_geral()
	await get_tree().process_frame
	_gerar_colina_mansao()
	await get_tree().process_frame
	_aplicar_texturas_cidade()
	await get_tree().process_frame
	_marcar_gerado()

func _gerar_sync() -> void:
	_gerar_quebrada()
	_gerar_base_rua_I()
	_gerar_bordas_serra()
	_gerar_transicao()
	_gerar_centro()
	_gerar_props_geral()
	_gerar_colina_mansao()
	_aplicar_texturas_cidade()
	_marcar_gerado()

# ---------- helpers ----------
func _ground_at(pos: Vector3) -> void:
	if _ground:
		var g := _ground.instantiate()
		g.position = pos
		add_child(g)
		_ensure_owner(g)

func _road_at(pos: Vector3, rot_y: float = 0.0) -> void:
	if _road_straight:
		var r := _road_straight.instantiate()
		r.position = Vector3(pos.x, 0.01, pos.z)
		r.rotation_degrees = Vector3(0, rot_y, 0)
		add_child(r)
		_ensure_owner(r)

func _building_at(scene: PackedScene, pos: Vector3, rot_y: float = 0.0, scale: float = 1.0) -> void:
	if scene == null: return
	var b := scene.instantiate()
	b.position = pos
	b.rotation_degrees = Vector3(0, rot_y, 0)
	b.scale = Vector3.ONE * scale
	add_child(b)
	_ensure_owner(b)

func _pos_O(ang: float) -> Vector3:
	return Vector3(oval_radius * cos(ang), 0, oval_center_z + oval_radius * sin(ang))

func _limpar_filhos() -> void:
	for c in get_children():
		remove_child(c)
		c.queue_free()

func _ensure_owner(n: Node) -> void:
	if Engine.is_editor_hint():
		var root := get_tree().edited_scene_root
		if root:
			n.owner = root

func _marcar_gerado() -> void:
	var marker := Node3D.new()
	marker.name = "CityGenerated"
	add_child(marker)
	_ensure_owner(marker)

# ---------- 1. QUEBRADA ----------
func _gerar_quebrada() -> void:
	var step := 1.0
	var x := -park_radius
	while x <= park_radius:
		var z := -park_radius
		while z <= park_radius:
			if x * x + z * z <= park_radius * park_radius:
				_ground_at(Vector3(x, 0, oval_center_z + z))
			z += step
		x += step
	var seg := 20
	for i in range(seg):
		var ang := (float(i) / float(seg)) * TAU
		var p := _pos_O(ang)
		_road_at(p, rad_to_deg(atan2(-oval_radius * sin(ang), oval_radius * cos(ang))))
	var segments := 10
	for ring in [oval_radius + 1.3, oval_radius - 1.0]:
		if ring < park_radius + 0.5:
			continue
		for i in range(segments):
			var ang := (float(i) / float(segments)) * TAU
			var px := ring * cos(ang)
			var pz := oval_center_z + ring * sin(ang)
			_ground_at(Vector3(px, 0, pz))
			if not _houses.is_empty():
				var h: PackedScene = _houses[_rng.randi() % _houses.size()]
				_building_at(h, Vector3(px + _rng.randf_range(-0.3, 0.3), 0, pz + _rng.randf_range(-0.3, 0.3)),
					_rng.randf_range(0, 360), _rng.randf_range(0.9, 1.1))
	if _mansao_dona_sol:
		_ground_at(Vector3(oval_radius + 2.5, 0, oval_center_z))
		_building_at(_mansao_dona_sol, Vector3(oval_radius + 2.5, 0, oval_center_z), 90, 1.0)
	if _ponto_onibus:
		_ground_at(Vector3(0, 0, oval_center_z + oval_radius + 0.3))
		_building_at(_ponto_onibus, Vector3(0, 0, oval_center_z + oval_radius + 0.3), 0, 1.0)
	if _garagem:
		_ground_at(Vector3(oval_radius + 1.5, 0, oval_center_z - 1.0))
		_building_at(_garagem, Vector3(oval_radius + 1.5, 0, oval_center_z - 1.0), -90, 1.0)
	if _grade:
		_building_at(_grade, Vector3(oval_radius + 1.5, 0, oval_center_z - 0.3), -90, 1.0)

# ---------- 2. BASE DA RUA I ----------
func _gerar_base_rua_I() -> void:
	var start_z := oval_center_z + oval_radius + 0.5
	var z := start_z
	while z <= start_z + 3.0:
		_road_at(Vector3(0, 0, z), 0)
		z += 1.0
	var side_x := -1.6
	var zp := start_z
	for m in [_esquina, _bar, _adega]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), 90, 1.0)
			zp += 1.2
	side_x = 1.6
	zp = start_z
	for m in [_mercado, _cabeleireiro, _brecho]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), -90, 1.0)
			zp += 1.2

# ---------- 3. BORDAS ----------
func _gerar_bordas_serra() -> void:
	var base_z := oval_center_z + oval_radius + 1.0
	var x := 2.5
	while x <= 6.0:
		_road_at(Vector3(x, 0, base_z), 90)
		x += 1.0
	if _bush:
		for i in range(3):
			var bx := 3.0 + _rng.randf() * 3.0
			var bz := base_z + _rng.randf_range(-1.5, 1.5)
			_building_at(_bush, Vector3(bx, 0, bz), 0, 1.0)

# ---------- 4. TRANSICAO ----------
func _gerar_transicao() -> void:
	var av_start := oval_center_z + oval_radius + 4.0
	var av_end := av_start + 4.0
	var z := av_start
	while z <= av_end:
		_road_at(Vector3(-0.6, 0, z), 0)
		_road_at(Vector3(0.6, 0, z), 0)
		z += 1.0
	if _posto:
		_ground_at(Vector3(-2.5, 0, av_start))
		_building_at(_posto, Vector3(-2.5, 0, av_start), 90, 1.0)
	if _delegacia:
		_ground_at(Vector3(2.5, 0, av_start + 2.0))
		_building_at(_delegacia, Vector3(2.5, 0, av_start + 2.0), -90, 0.8)
	var side_x := -1.6
	var zp := av_start + 0.5
	for m in [_lanch, _oficina, _conveniencia]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), 90, 1.0)
			zp += 1.3

# ---------- 5. CENTRO ----------
func _gerar_centro() -> void:
	var center_start := oval_center_z + oval_radius + 9.0
	var z := center_start
	while z <= center_start + 1.0:
		_road_at(Vector3(0, 0, z), 0)
		z += 1.0
	if _shopping:
		_ground_at(Vector3(0, 0, center_start + 2.0))
		_building_at(_shopping, Vector3(0, 0, center_start + 2.0), 0, 0.7)
	if _predio:
		_ground_at(Vector3(-3.0, 0, center_start + 2.0))
		_building_at(_predio, Vector3(-3.0, 0, center_start + 2.0), 90, 1.0)
	if _hotel:
		_ground_at(Vector3(3.0, 0, center_start + 2.0))
		_building_at(_hotel, Vector3(3.0, 0, center_start + 2.0), -90, 1.0)
	if _fonte:
		_ground_at(Vector3(0, 0, center_start + 4.5))
		_building_at(_fonte, Vector3(0, 0, center_start + 4.5), 0, 1.0)
	if _monumento:
		_ground_at(Vector3(0, 0, center_start + 5.5))
		_building_at(_monumento, Vector3(0, 0, center_start + 5.5), 0, 1.0)

# ---------- props gerais ----------
func _gerar_props_geral() -> void:
	var start_z := oval_center_z + oval_radius + 0.5
	var end_z := oval_center_z + oval_radius + 9.0
	var z := start_z
	while z <= end_z:
		if _rng.randf() < 0.4 and _bush:
			_building_at(_bush, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.25 and _bench:
			_building_at(_bench, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.12 and _arvore:
			_building_at(_arvore, Vector3(_rng.randf_range(-3.0, 3.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		z += 1.5

# ---------- 6. COLINA ----------
func _gerar_colina_mansao() -> void:
	var pts := [Vector3(-4.0, 0, 6.0), Vector3(-5.5, 0, 7.5), Vector3(-6.5, 0, 9.0),
				Vector3(-7.0, 0, 10.5), Vector3(-6.0, 0, 11.5)]
	for i in range(pts.size() - 1):
		var a := pts[i]
		var b := pts[i + 1]
		var dir := (b - a)
		var rot := rad_to_deg(atan2(dir.x, dir.z))
		var steps := 3
		for s in range(steps):
			var t := float(s) / float(steps)
			var p := a.lerp(b, t)
			_road_at(p, rot)
	if _mansao:
		_ground_at(Vector3(-6.0, 0, 11.5))
		_building_at(_mansao, Vector3(-6.0, 0, 11.5), 180, 1.2)

func _aplicar_texturas_cidade() -> void:
	var script = load("res://Scripts/growside/city_texture_applicator.gd")
	if script == null:
		return
	var aplicador = script.new()
	if aplicador.has_method("aplicar"):
		aplicador.aplicar(self)
	aplicador.free()
