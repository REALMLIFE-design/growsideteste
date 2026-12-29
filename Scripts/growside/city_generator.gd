@tool
extends Node3D
## CityGenerator - Layout completo do GROWSIDE.
## Geracao em etapas (frames) para nao travar no Android.
## Zonas: Quebrada, Rua I, Serra/Montanhas, Transicao, Centro, Downtown,
##        Orla/Praia/Pier, Porto, Area Abandonada, Lago, Rio, Pontes.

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
var _barril: PackedScene
var _dumpster: PackedScene
var _watertower: PackedScene
var _lamp_post: PackedScene
var _trash_can: PackedScene
var _mailbox: PackedScene
var _phone_booth: PackedScene
var _sign_post: PackedScene
var _fire_hydrant: PackedScene
var _traffic_light: PackedScene
var _trash_a: PackedScene
var _trash_b: PackedScene
var _fire_escape: PackedScene
var _hot_dog_vendor: PackedScene
var _bodega: PackedScene
var _loteria: PackedScene
var _neon_24h: PackedScene
var _neon_sign: PackedScene
var _abandoned_building: PackedScene
var _park_bench: PackedScene
var _bollard: PackedScene
var _crate: PackedScene
var _planter: PackedScene
var _road_sign: PackedScene
var _traffic_cone: PackedScene
var _street_lamp: PackedScene
var _tree_simple: PackedScene
var _palmeira: PackedScene
var _pier_struct: PackedScene
var _estacionamento: PackedScene
var _cerro: PackedScene
var _kenney_building_a: PackedScene
var _kenney_building_b: PackedScene
var _kenney_building_c: PackedScene
var _kenney_building_d: PackedScene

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
	_dumpster = load("res://City/dumpster.gltf") as PackedScene
	_watertower = load("res://City/watertower.gltf") as PackedScene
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
	_barril = load("res://Models/barril.glb") as PackedScene
	# urban details
	_lamp_post = load("res://Models/urban_details/lamp_post_full.glb") as PackedScene
	_trash_can = load("res://Models/urban_details/trash_can_street.glb") as PackedScene
	_mailbox = load("res://Models/urban_details/mailbox_glb") as PackedScene
	_phone_booth = load("res://Models/urban_details/phone_booth.glb") as PackedScene
	_sign_post = load("res://Models/urban_details/sign_post.glb") as PackedScene
	_fire_escape = load("res://Models/urban_details/fire_escape.glb") as PackedScene
	_hot_dog_vendor = load("res://Models/urban_details/hot_dog_vendor.glb") as PackedScene
	_bodega = load("res://Models/urban_details/bodega.glb") as PackedScene
	_loteria = load("res://Models/urban_details/loteria.glb") as PackedScene
	_neon_24h = load("res://Models/urban_details/neon_24h.glb") as PackedScene
	_neon_sign = load("res://Models/urban_details/neon_sign.glb") as PackedScene
	_abandoned_building = load("res://Models/urban_details/abandoned_building.glb") as PackedScene
	_park_bench = load("res://Models/urban_details/park_bench.glb") as PackedScene
	# sculta props
	_bollard = load("res://Models/sculta/bollard.glb") as PackedScene
	_crate = load("res://Models/sculta/crate.glb") as PackedScene
	_planter = load("res://Models/sculta/planter.glb") as PackedScene
	_road_sign = load("res://Models/sculta/road_sign.glb") as PackedScene
	_traffic_cone = load("res://Models/sculta/traffic_cone.glb") as PackedScene
	_street_lamp = load("res://Models/sculta/street_lamp.glb") as PackedScene
	_tree_simple = load("res://Models/sculta/tree_simple.glb") as PackedScene
	# ambiente
	_palmeira = load("res://Models/ambiente/palmeira.glb") as PackedScene
	_pier_struct = load("res://Models/ambiente/pier_struct.glb") as PackedScene
	_estacionamento = load("res://Models/ambiente/estacionamento.glb") as PackedScene
	_cerro = load("res://Models/ambiente/cerro.glb") as PackedScene
	# city props
	_fire_hydrant = load("res://City/firehydrant.gltf") as PackedScene
	_traffic_light = load("res://City/trafficlight_C.gltf") as PackedScene
	_trash_a = load("res://City/trash_A.gltf") as PackedScene
	_trash_b = load("res://City/trash_B.gltf") as PackedScene
	# kenney buildings for downtown/port
	_kenney_building_a = load("res://City/kenney/wrappers/building_k_a.tscn") as PackedScene
	_kenney_building_b = load("res://City/kenney/wrappers/building_k_b.tscn") as PackedScene
	_kenney_building_c = load("res://City/kenney/wrappers/building_k_c.tscn") as PackedScene
	_kenney_building_d = load("res://City/kenney/wrappers/building_k_d.tscn") as PackedScene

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
	_gerar_downtown()
	await get_tree().process_frame
	_gerar_props_geral()
	await get_tree().process_frame
	_gerar_detalhes_urbanos()
	await get_tree().process_frame
	_gerar_colina_mansao()
	await get_tree().process_frame
	_gerar_montanhas()
	await get_tree().process_frame
	_gerar_lago()
	await get_tree().process_frame
	_gerar_rio()
	await get_tree().process_frame
	_gerar_pontes()
	await get_tree().process_frame
	_gerar_orla_praia()
	await get_tree().process_frame
	_gerar_porto()
	await get_tree().process_frame
	_gerar_area_abandonada()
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
	_gerar_downtown()
	_gerar_props_geral()
	_gerar_detalhes_urbanos()
	_gerar_colina_mansao()
	_gerar_montanhas()
	_gerar_lago()
	_gerar_rio()
	_gerar_pontes()
	_gerar_orla_praia()
	_gerar_porto()
	_gerar_area_abandonada()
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

func _water_at(pos: Vector3, size: Vector2) -> void:
	var mi := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = size
	mi.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.15, 0.35, 0.6, 0.85)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 0.1
	mat.metallic = 0.0
	mi.material_override = mat
	mi.position = Vector3(pos.x, -0.05, pos.z)
	add_child(mi)
	_ensure_owner(mi)

func _sand_at(pos: Vector3, size: Vector2 = Vector2(1.0, 1.0)) -> void:
	var mi := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = size
	mi.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.85, 0.75, 0.55, 1.0)
	mat.roughness = 0.9
	mi.material_override = mat
	mi.position = Vector3(pos.x, -0.02, pos.z)
	add_child(mi)
	_ensure_owner(mi)

func _kenney_at(idx: int, pos: Vector3, rot_y: float = 0.0) -> void:
	var scenes := [_kenney_building_a, _kenney_building_b, _kenney_building_c, _kenney_building_d]
	if scenes.is_empty(): return
	var s: PackedScene = scenes[idx % scenes.size()]
	if s == null: return
	_building_at(s, pos, rot_y, 1.0)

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
	for ring: float in [oval_radius + 1.3, oval_radius - 1.0]:
		if ring < park_radius + 0.5:
			continue
		for i in range(segments):
			var ang := (float(i) / float(segments)) * TAU
			var px: float = ring * cos(ang)
			var pz: float = oval_center_z + ring * sin(ang)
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
	# lixo na quebrada
	if _trash_can:
		for i in range(6):
			_building_at(_trash_can, Vector3(_rng.randf_range(-2.5, 2.5), 0, oval_center_z + _rng.randf_range(-2.5, 2.5)), 0, 1.0)
	# barris na quebrada
	if _barril:
		for i in range(4):
			_building_at(_barril, Vector3(_rng.randf_range(-2.5, 2.5), 0, oval_center_z + _rng.randf_range(-2.5, 2.5)), 0, 1.0)
	# postes de luz na quebrada
	if _lamp_post:
		for i in range(6):
			var ang := (float(i) / 6.0) * TAU
			var px := (oval_radius + 0.5) * cos(ang)
			var pz := oval_center_z + (oval_radius + 0.5) * sin(ang)
			_building_at(_lamp_post, Vector3(px, 0, pz), 0, 1.0)
	# lixo espalhado (trash A/B)
	if _trash_a:
		for i in range(8):
			_building_at(_trash_a, Vector3(_rng.randf_range(-3.0, 3.0), 0, oval_center_z + _rng.randf_range(-3.0, 3.0)), _rng.randf_range(0, 360), 1.0)
	if _trash_b:
		for i in range(8):
			_building_at(_trash_b, Vector3(_rng.randf_range(-3.0, 3.0), 0, oval_center_z + _rng.randf_range(-3.0, 3.0)), _rng.randf_range(0, 360), 1.0)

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

# ---------- 3. BORDAS / SERRA ----------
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

# ---------- 5B. DOWNTOWN EXPANDIDO ----------
func _gerar_downtown() -> void:
	var ds := oval_center_z + oval_radius + 10.0
	# avenida principal (2 faixas)
	var z := ds
	while z <= ds + 6.0:
		_road_at(Vector3(-0.6, 0, z), 0)
		_road_at(Vector3(0.6, 0, z), 0)
		z += 1.0
	# arranha-ceus dos dois lados
	var i := 0
	var zz := ds
	while zz <= ds + 6.0:
		if _kenney_building_a or _kenney_building_b or _kenney_building_c or _kenney_building_d:
			_kenney_at(i, Vector3(-4.0, 0, zz), 90)
			_kenney_at(i + 1, Vector3(4.0, 0, zz), -90)
		if _predio:
			if i % 3 == 0:
				_ground_at(Vector3(-7.0, 0, zz))
				_building_at(_predio, Vector3(-7.0, 0, zz), 90, 1.2)
			if i % 3 == 1:
				_ground_at(Vector3(7.0, 0, zz))
				_building_at(_predio, Vector3(7.0, 0, zz), -90, 1.2)
		zz += 2.5
		i += 1
	# telas de LED / monumento
	if _monumento:
		_ground_at(Vector3(0, 0, ds + 5.0))
		_building_at(_monumento, Vector3(0, 0, ds + 5.0), 0, 1.5)
	# postes de luz downtown
	if _lamp_post:
		var dz := ds
		while dz <= ds + 5.0:
			_building_at(_lamp_post, Vector3(-5.5, 0, dz), 0, 1.0)
			_building_at(_lamp_post, Vector3(5.5, 0, dz), 0, 1.0)
			dz += 2.0
	# lixeiras downtown
	if _trash_can:
		for _k in range(6):
			_building_at(_trash_can, Vector3(_rng.randf_range(-5.0, 5.0), 0, ds + _rng.randf_range(0.0, 5.0)), 0, 1.0)
	# bancos downtown
	if _park_bench:
		for _k in range(4):
			_building_at(_park_bench, Vector3(_rng.randf_range(-4.0, 4.0), 0, ds + _rng.randf_range(0.0, 5.0)), 0, 1.0)
	# arbustos/planters downtown
	if _bush:
		for _k in range(8):
			_building_at(_bush, Vector3(_rng.randf_range(-5.0, 5.0), 0, ds + _rng.randf_range(0.0, 5.0)), 0, 0.8)
	# estacionamento downtown
	if _estacionamento:
		_ground_at(Vector3(6.0, 0, ds + 3.0))
		_building_at(_estacionamento, Vector3(6.0, 0, ds + 3.0), 0, 1.0)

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

# ---------- DETALHES URBANOS ----------
func _gerar_detalhes_urbanos() -> void:
	# postes de luz ao longo da Rua I e transição
	var z := oval_center_z + oval_radius + 0.5
	while z <= oval_center_z + oval_radius + 12.0:
		if _lamp_post:
			_building_at(_lamp_post, Vector3(-2.5, 0, z), 0, 1.0)
			_building_at(_lamp_post, Vector3(2.5, 0, z), 0, 1.0)
		if _trash_can and _rng.randf() < 0.5:
			_building_at(_trash_can, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _mailbox and _rng.randf() < 0.3:
			_building_at(_mailbox, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _fire_hydrant and _rng.randf() < 0.2:
			_building_at(_fire_hydrant, Vector3(_rng.randf_range(-2.5, 2.5), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _traffic_light and _rng.randf() < 0.15:
			_building_at(_traffic_light, Vector3(0, 0, z), 0, 1.0)
		z += 2.0
	# lixo nas ruas
	if _trash_a:
		for i in range(15):
			_building_at(_trash_a, Vector3(_rng.randf_range(-3.0, 3.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), _rng.randf_range(0, 360), 1.0)
	if _trash_b:
		for i in range(15):
			_building_at(_trash_b, Vector3(_rng.randf_range(-3.0, 3.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), _rng.randf_range(0, 360), 1.0)
	# cabine telefônica (quebrada)
	if _phone_booth:
		for i in range(3):
			_building_at(_phone_booth, Vector3(_rng.randf_range(-2.5, 2.5), 0, oval_center_z + _rng.randf_range(0, 3)), 0, 1.0)
	# placas de sinalização
	if _sign_post:
		for i in range(8):
			_building_at(_sign_post, Vector3(_rng.randf_range(-4.0, 4.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), _rng.randf_range(0, 360), 1.0)
	# bolardos (orla e centro)
	if _bollard:
		for i in range(12):
			_building_at(_bollard, Vector3(_rng.randf_range(-6.0, 6.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), 0, 1.0)
	# caixotes (porto e abandonada)
	if _crate:
		for i in range(10):
			_building_at(_crate, Vector3(_rng.randf_range(6.0, 12.0), 0, _rng.randf_range(8.0, 14.0)), _rng.randf_range(0, 360), 1.0)
	# planters (downtown e orla)
	if _planter:
		for i in range(8):
			_building_at(_planter, Vector3(_rng.randf_range(-5.0, 5.0), 0, _rng.randf_range(oval_center_z + 8.0, oval_center_z + 14.0)), 0, 1.0)
	# placas de trânsito
	if _road_sign:
		for i in range(6):
			_building_at(_road_sign, Vector3(_rng.randf_range(-4.0, 4.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), _rng.randf_range(0, 360), 1.0)
	# cones de trânsito (obras/abandonada)
	if _traffic_cone:
		for i in range(8):
			_building_at(_traffic_cone, Vector3(_rng.randf_range(7.0, 12.0), 0, _rng.randf_range(8.0, 14.0)), 0, 1.0)
	# postes de luz alternativos (sculta)
	if _street_lamp:
		for i in range(8):
			_building_at(_street_lamp, Vector3(_rng.randf_range(-8.0, 8.0), 0, _rng.randf_range(oval_center_z, oval_center_z + oval_radius + 12.0)), 0, 1.0)
	# árvores simples (mais variedade)
	if _tree_simple:
		for i in range(15):
			_building_at(_tree_simple, Vector3(_rng.randf_range(-12.0, 12.0), 0, _rng.randf_range(-6.0, 12.0)), _rng.randf_range(0, 360), _rng.randf_range(0.8, 1.2))
	# escadas de incêndio nos prédios (downtown)
	if _fire_escape:
		for i in range(4):
			var dz := oval_center_z + oval_radius + 10.0 + i * 2.0
			_building_at(_fire_escape, Vector3(-7.5, 0, dz), 90, 1.0)
			_building_at(_fire_escape, Vector3(7.5, 0, dz), -90, 1.0)
	# vendedor de hot dog (orla e centro)
	if _hot_dog_vendor:
		_building_at(_hot_dog_vendor, Vector3(-8.0, 0, -2.0), 0, 1.0)
		_building_at(_hot_dog_vendor, Vector3(0, 0, oval_center_z + oval_radius + 9.5), 0, 1.0)
	# bodega (quebrada)
	if _bodega:
		_building_at(_bodega, Vector3(-3.5, 0, oval_center_z + 1.0), 90, 1.0)
	# loteria (quebrada)
	if _loteria:
		_building_at(_loteria, Vector3(3.5, 0, oval_center_z + 2.0), -90, 1.0)
	# neon 24h (posto de gasolina)
	if _neon_24h:
		_building_at(_neon_24h, Vector3(-2.5, 0, oval_center_z + oval_radius + 4.0), 90, 1.0)
	# neon signs (downtown)
	if _neon_sign:
		for i in range(3):
			var dz := oval_center_z + oval_radius + 10.0 + i * 2.5
			_building_at(_neon_sign, Vector3(-5.0, 0, dz), 90, 1.0)
			_building_at(_neon_sign, Vector3(5.0, 0, dz), -90, 1.0)
	# prédios abandonados (rust district)
	if _abandoned_building:
		for i in range(3):
			var ax := 8.0 + i * 2.0
			var az := 10.0 + _rng.randf() * 4.0
			_building_at(_abandoned_building, Vector3(ax, 0, az), _rng.randf_range(0, 360), 1.0)
	# banco de parque (orla)
	if _park_bench:
		for i in range(5):
			_building_at(_park_bench, Vector3(-10.0 + i * 2.0, 0, -4.0), 0, 1.0)

# ---------- 6. COLINA ----------
func _gerar_colina_mansao() -> void:
	var pts := [Vector3(-4.0, 0, 6.0), Vector3(-5.5, 0, 7.5), Vector3(-6.5, 0, 9.0),
				Vector3(-7.0, 0, 10.5), Vector3(-6.0, 0, 11.5)]
	for i in range(pts.size() - 1):
		var a: Vector3 = pts[i]
		var b: Vector3 = pts[i + 1]
		var dir: Vector3 = (b - a)
		var rot := rad_to_deg(atan2(dir.x, dir.z))
		var steps := 3
		for s in range(steps):
			var t := float(s) / float(steps)
			var p: Vector3 = a.lerp(b, t)
			_road_at(p, rot)
	if _mansao:
		_ground_at(Vector3(-6.0, 0, 11.5))
		_building_at(_mansao, Vector3(-6.0, 0, 11.5), 180, 1.2)

# ---------- 7. MONTANHAS (Serra expandida) ----------
func _gerar_montanhas() -> void:
	var base_z := oval_center_z + oval_radius + 1.0
	# estrada de terra subindo a leste
	var x := 6.0
	while x <= 12.0:
		_road_at(Vector3(x, 0, base_z), 90)
		x += 1.0
	# trilhas off-road
	var trilha_z := base_z + 2.0
	var tx := 7.0
	while tx <= 11.0:
		_road_at(Vector3(tx, 0, trilha_z), 90)
		tx += 1.5
	# floresta densa de pinheiros
	if _arvore:
		for i in range(60):
			var ax := _rng.randf_range(6.0, 14.0)
			var az := _rng.randf_range(base_z - 5.0, base_z + 5.0)
			_building_at(_arvore, Vector3(ax, 0, az), _rng.randf_range(0, 360), _rng.randf_range(0.8, 1.4))
	# arbustos na montanha
	if _bush:
		for i in range(40):
			var bx := _rng.randf_range(6.0, 14.0)
			var bz := _rng.randf_range(base_z - 5.0, base_z + 5.0)
			_building_at(_bush, Vector3(bx, 0, bz), 0, 1.0)
	# mirante de madeira + antenas
	if _monumento:
		_ground_at(Vector3(10.0, 0, base_z + 1.0))
		_building_at(_monumento, Vector3(10.0, 0, base_z + 1.0), 0, 1.0)
	# colina/cerro
	if _cerro:
		_building_at(_cerro, Vector3(11.0, 0, base_z - 3.0), 0, 1.0)
		_building_at(_cerro, Vector3(13.0, 0, base_z + 2.0), 0, 1.0)
	if _watertower:
		_ground_at(Vector3(12.0, 0, base_z - 2.0))
		_building_at(_watertower, Vector3(12.0, 0, base_z - 2.0), 0, 1.0)

# ---------- 8. LAGO ----------
func _gerar_lago() -> void:
	var lx := 9.0
	var lz := -2.0
	_water_at(Vector3(lx, 0, lz), Vector2(6.0, 4.0))
	# piers no lago
	var px := lx - 2.0
	while px <= lx + 2.0:
		_road_at(Vector3(px, 0, lz + 2.5), 0)
		px += 1.0
	if _bench:
		for i in range(4):
			_building_at(_bench, Vector3(lx - 2.0 + i * 1.5, 0, lz + 3.0), 0, 1.0)

# ---------- 9. RIO ----------
func _gerar_rio() -> void:
	# rio navegavel do lago ate o mar (oeste/sul)
	var segs := 12
	var start := Vector3(9.0, 0, -2.0)
	var end := Vector3(-10.0, 0, -6.0)
	for i in range(segs):
		var t := float(i) / float(segs - 1)
		var p := start.lerp(end, t)
		_water_at(p, Vector2(1.2, 1.2))

# ---------- 10. PONTES ----------
func _gerar_pontes() -> void:
	# ponte sobre o rio (meio do caminho)
	var mid := Vector3(-0.5, 0, -4.0)
	var x := mid.x - 3.0
	while x <= mid.x + 3.0:
		_road_at(Vector3(x, 0, mid.z), 90)
		x += 1.0
	# ponte suspensa (golden gate style) ao norte
	var bridge_z := oval_center_z + oval_radius + 12.0
	var bx := -2.0
	while bx <= 2.0:
		_road_at(Vector3(bx, 0, bridge_z), 0)
		bx += 1.0

# ---------- 11. ORLA / PRAIA / PIER ----------
func _gerar_orla_praia() -> void:
	var beach_x := -10.0
	var beach_z := -2.0
	# faixa de areia (plano maior para performance)
	_sand_at(Vector3(-9.5, 0, -1.0), Vector2(9.0, 10.0))
	# calçadão (passeio)
	var cz := beach_z
	var cx := beach_x - 1.0
	while cx <= beach_x + 1.0:
		_road_at(Vector3(cx, 0, beach_z - 4.0), 0)
		cx += 1.0
	# píer de madeira
	var pier_x := beach_x - 3.0
	var pz := beach_z - 6.0
	while pz <= beach_z - 1.0:
		_road_at(Vector3(pier_x, 0, pz), 0)
		pz += 1.0
	# roda-gigante (monumento como placeholder)
	if _monumento:
		_ground_at(Vector3(pier_x, 0, beach_z - 7.0))
		_building_at(_monumento, Vector3(pier_x, 0, beach_z - 7.0), 0, 2.0)
	# postos de salva-vidas (bush como placeholder colorido)
	if _bush:
		for i in range(6):
			_building_at(_bush, Vector3(beach_x - 6.0 + i * 2.5, 0, beach_z - 5.5), 0, 1.2)
	# lixeiras na praia
	if _trash_can:
		for i in range(4):
			_building_at(_trash_can, Vector3(beach_x - 4.0 + i * 3.0, 0, beach_z - 3.0), 0, 1.0)
	# bancos na orla
	if _park_bench:
		for i in range(6):
			_building_at(_park_bench, Vector3(beach_x - 5.0 + i * 2.0, 0, beach_z - 1.5), 0, 1.0)
	# postes de luz na orla
	if _lamp_post:
		for i in range(5):
			_building_at(_lamp_post, Vector3(beach_x - 5.0 + i * 2.5, 0, beach_z - 4.0), 0, 1.0)
	# palmeiras na praia
	if _palmeira:
		for i in range(8):
			_building_at(_palmeira, Vector3(beach_x - 6.0 + i * 2.0, 0, beach_z - 6.0), 0, 1.0)
	# estrutura do píer
	if _pier_struct:
		_building_at(_pier_struct, Vector3(pier_x, 0, beach_z - 3.0), 0, 1.0)
	# academia ao ar livre / quadras (benches)
	if _bench:
		for i in range(6):
			_building_at(_bench, Vector3(beach_x - 4.0 + i * 1.5, 0, beach_z - 2.0), 0, 1.0)
	# lojas na orla
	var lojas := [_mercado, _brecho, _lanch]
	var lz := beach_z - 3.0
	for m in lojas:
		if m:
			_ground_at(Vector3(beach_x + 2.0, 0, lz))
			_building_at(m, Vector3(beach_x + 2.0, 0, lz), -90, 1.0)
			lz += 2.0

# ---------- 12. ZONA PORTUARIA ----------
func _gerar_porto() -> void:
	var port_x := -11.0
	var port_z := 6.0
	# píeres de concreto
	var pz := port_z
	while pz <= port_z + 8.0:
		_road_at(Vector3(port_x, 0, pz), 0)
		pz += 1.0
	var pz2 := port_z
	while pz2 <= port_z + 8.0:
		_road_at(Vector3(port_x + 2.0, 0, pz2), 0)
		pz2 += 1.0
	# labirinto de contêineres (boxes) - mais denso
	if _kenney_building_a or _kenney_building_b or _kenney_building_c or _kenney_building_d:
		var cx := port_x + 4.0
		var cz := port_z
		while cz <= port_z + 8.0:
			_kenney_at(0, Vector3(cx, 0, cz), 0)
			_kenney_at(1, Vector3(cx + 2.0, 0, cz), 0)
			_kenney_at(2, Vector3(cx + 4.0, 0, cz), 0)
			_kenney_at(3, Vector3(cx + 6.0, 0, cz), 0)
			cz += 2.5
	# contêineres empilhados (segunda fileira)
	if _kenney_building_a or _kenney_building_b:
		var cx2 := port_x + 4.0
		var cz2 := port_z + 1.0
		while cz2 <= port_z + 7.0:
			_kenney_at(0, Vector3(cx2, 0, cz2), 90)
			_kenney_at(1, Vector3(cx2 + 2.0, 0, cz2), 90)
			cz2 += 3.0
	# galpões logísticos
	if _predio:
		_ground_at(Vector3(port_x - 3.0, 0, port_z + 2.0))
		_building_at(_predio, Vector3(port_x - 3.0, 0, port_z + 2.0), 90, 1.0)
		_ground_at(Vector3(port_x - 3.0, 0, port_z + 6.0))
		_building_at(_predio, Vector3(port_x - 3.0, 0, port_z + 6.0), 90, 1.0)
	# guindaste (watertower como placeholder)
	if _watertower:
		_ground_at(Vector3(port_x + 6.0, 0, port_z + 4.0))
		_building_at(_watertower, Vector3(port_x + 6.0, 0, port_z + 4.0), 0, 1.5)
	# trilhos de trem
	var tx := port_x + 8.0
	var tz := port_z
	while tz <= port_z + 8.0:
		_road_at(Vector3(tx, 0, tz), 0)
		tz += 1.0
	# cercas (steel grille)
	if _grade:
		var gx := port_x - 1.0
		var gz := port_z
		while gz <= port_z + 8.0:
			_building_at(_grade, Vector3(gx, 0, gz), 90, 1.0)
			gz += 2.0

# ---------- 13. AREA ABANDONADA (Rust District) ----------
func _gerar_area_abandonada() -> void:
	var ax := 8.0
	var az := 10.0
	# ruas deterioradas
	var z := az
	while z <= az + 6.0:
		_road_at(Vector3(ax, 0, z), 0)
		z += 1.0
	var z2 := az
	while z2 <= az + 6.0:
		_road_at(Vector3(ax + 3.0, 0, z2), 0)
		z2 += 1.0
	# galpões desativados / fábricas
	if _kenney_building_c or _kenney_building_d:
		var gz := az
		var i := 0
		while gz <= az + 6.0:
			_kenney_at(2, Vector3(ax - 3.0, 0, gz), 0)
			_kenney_at(3, Vector3(ax + 6.0, 0, gz), 0)
			gz += 3.0
			i += 1
	# sucata / lixo (mais denso)
	if _dumpster:
		for _k in range(10):
			_building_at(_dumpster, Vector3(ax + _rng.randf_range(-2.0, 5.0), 0, az + _rng.randf_range(0.0, 6.0)), _rng.randf_range(0, 360), 1.0)
	if _barril:
		for _k in range(12):
			_building_at(_barril, Vector3(ax + _rng.randf_range(-2.0, 5.0), 0, az + _rng.randf_range(0.0, 6.0)), 0, 1.0)
	# carros queimados (bush como placeholder)
	if _bush:
		for _k in range(8):
			_building_at(_bush, Vector3(ax + _rng.randf_range(-1.0, 4.0), 0, az + _rng.randf_range(0.0, 6.0)), _rng.randf_range(0, 360), 1.0)
	# lixo espalhado
	if _trash_a:
		for _k in range(10):
			_building_at(_trash_a, Vector3(ax + _rng.randf_range(-3.0, 6.0), 0, az + _rng.randf_range(0.0, 6.0)), _rng.randf_range(0, 360), 1.0)
	if _trash_b:
		for _k in range(10):
			_building_at(_trash_b, Vector3(ax + _rng.randf_range(-3.0, 6.0), 0, az + _rng.randf_range(0.0, 6.0)), _rng.randf_range(0, 360), 1.0)
	# mais prédios abandonados
	if _abandoned_building:
		for _k in range(5):
			var aax := ax + _rng.randf_range(-3.0, 7.0)
			var aaz := az + _rng.randf_range(0.0, 6.0)
			_building_at(_abandoned_building, Vector3(aax, 0, aaz), _rng.randf_range(0, 360), 1.0)
	# poste sem luz (watertower)
	if _watertower:
		_ground_at(Vector3(ax + 1.5, 0, az + 3.0))
		_building_at(_watertower, Vector3(ax + 1.5, 0, az + 3.0), 0, 1.0)

func _aplicar_texturas_cidade() -> void:
	var script = load("res://Scripts/growside/city_texture_applicator.gd")
	if script == null:
		return
	var aplicador = script.new()
	if aplicador.has_method("aplicar"):
		aplicador.aplicar(self)
	aplicador.free()