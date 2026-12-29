@tool
extends Node3D
## CityGenerator - Layout completo do GROWSIDE:
## 1. Quebrada (O redondo/cul-de-sac) - casas simples, Quintal, Dona Sol, Ponto de onibus.
## 2. Base da Rua I - Esquina/Bar/Adega (um lado) vs Mercado/Cabeleireiro/Brecho (outro).
## 3. Bordas - estrada de terra para a Serra.
## 4. Zona de transicao (avenida 4 faixas) - Posto, Delegacia, Lanchonete, Oficina, Conveniencia.
## 5. Topo - Centro moderno (Shopping, Arranha-ceus, Orla/turistico).
## Geração em etapas (frames) para não travar no Android.

@export var oval_radius: float = 2.8
@export var park_radius: float = 1.2
@export var oval_center_z: float = -5.0
@export var seed_value: int = 12345
@export var mobile_mode: bool = true

var _rng: RandomNumberGenerator
var _ground: PackedScene
var _road_straight: PackedScene
var _houses: Array[PackedScene] = []

func _ready() -> void:
	# Evita regenerar se a cidade ja foi gerada/salva.
	if get_child_count() > 0:
		return
	_rng = RandomNumberGenerator.new()
	_rng.seed = seed_value
	_carregar_recursos()
	# No editor, gera de forma sincrona para que o bake capture a cidade.
	if Engine.is_editor_hint() or not mobile_mode:
		_gerar_sync()
	else:
		_gerar_async()

func _carregar_recursos() -> void:
	_ground = load("res://City/base.gltf") as PackedScene
	_road_straight = load("res://City/road_straight.gltf") as PackedScene
	# casas simples (madeira/tijolo)
	for p in ["res://Models/casinha_simples.glb", "res://Models/casinha_madeira.glb",
			  "res://Models/casinha_pequena.glb", "res://Models/casinha_popular_01.glb",
			  "res://Models/casinha_popular_02.glb", "res://Models/casinha_colorida.glb",
			  "res://Models/casinha_media.glb", "res://Models/casinha_varanda.glb"]:
		var s := load(p) as PackedScene
		if s: _houses.append(s)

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
	_gerar_beltway()
	await get_tree().process_frame
	_gerar_colina_mansao()
	await get_tree().process_frame
	_aplicar_texturas_cidade()

func _gerar_sync() -> void:
	_gerar_quebrada()
	_gerar_base_rua_I()
	_gerar_bordas_serra()
	_gerar_transicao()
	_gerar_centro()
	_gerar_props_geral()
	_gerar_beltway()
	_gerar_colina_mansao()
	_aplicar_texturas_cidade()

# ---------- helpers ----------
func _ground_at(pos: Vector3) -> void:
	if _ground:
		var g := _ground.instantiate()
		g.position = pos
		add_child(g)

func _road_at(pos: Vector3, rot_y: float = 0.0) -> void:
	if _road_straight:
		var r := _road_straight.instantiate()
		r.position = Vector3(pos.x, 0.01, pos.z)
		r.rotation_degrees = Vector3(0, rot_y, 0)
		add_child(r)

func _building_at(scene: PackedScene, pos: Vector3, rot_y: float = 0.0, scale: float = 1.0) -> void:
	if scene == null: return
	var b := scene.instantiate()
	b.position = pos
	b.rotation_degrees = Vector3(0, rot_y, 0)
	b.scale = Vector3.ONE * scale
	add_child(b)

func _pos_O(ang: float) -> Vector3:
	return Vector3(oval_radius * cos(ang), 0, oval_center_z + oval_radius * sin(ang))

# ---------- 1. QUEBRADA ----------
func _gerar_quebrada() -> void:
	# parquinho dentro do O
	var step := 1.0
	var x := -park_radius
	while x <= park_radius:
		var z := -park_radius
		while z <= park_radius:
			if x * x + z * z <= park_radius * park_radius:
				_ground_at(Vector3(x, 0, oval_center_z + z))
			z += step
		x += step
	# anel O
	var seg := 20
	for i in range(seg):
		var ang := (float(i) / float(seg)) * TAU
		var p := _pos_O(ang)
		_road_at(p, rad_to_deg(atan2(-oval_radius * sin(ang), oval_radius * cos(ang))))
	# casas dos dois lados do O (Grove Street)
	var segments := 14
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
	# Dona Sol (casa grande) a leste do O
	var dona := load("res://Models/mansao_dona_sol.glb") as PackedScene
	if dona:
		_ground_at(Vector3(oval_radius + 2.5, 0, oval_center_z))
		_building_at(dona, Vector3(oval_radius + 2.5, 0, oval_center_z), 90, 1.0)
	# Ponto de onibus na entrada do circulo (fundo do O)
	var bus := load("res://Models/ponto_onibus.glb") as PackedScene
	if bus:
		_ground_at(Vector3(0, 0, oval_center_z + oval_radius + 0.3))
		_building_at(bus, Vector3(0, 0, oval_center_z + oval_radius + 0.3), 0, 1.0)
	# Garagem com grade de aco na frente (lado leste do O)
	var garagem := load("res://Models/garagem_smokeway.glb") as PackedScene
	var grade := load("res://Models/urban_details/steel_grille.glb") as PackedScene
	if garagem:
		_ground_at(Vector3(oval_radius + 1.5, 0, oval_center_z - 1.0))
		_building_at(garagem, Vector3(oval_radius + 1.5, 0, oval_center_z - 1.0), -90, 1.0)
	if grade:
		_building_at(grade, Vector3(oval_radius + 1.5, 0, oval_center_z - 0.3), -90, 1.0)

# ---------- 2. BASE DA RUA I ----------
func _gerar_base_rua_I() -> void:
	# rua reta descendo do fundo do O
	var start_z := oval_center_z + oval_radius + 0.5
	var z := start_z
	while z <= start_z + 3.0:
		_road_at(Vector3(0, 0, z), 0)
		z += 1.0
	# um lado: Esquina, Bar, Adega
	var esquina := load("res://Models/esquina_banca.glb") as PackedScene
	var bar := load("res://Models/bar_sinuca.glb") as PackedScene
	var adega := load("res://Models/adega.glb") as PackedScene
	# outro lado: Mercado, Cabeleireiro (modelo US), Brecho (loja_marquise)
	var mercado := load("res://Models/mercadinho.glb") as PackedScene
	var cabeleireiro := load("res://Models/us_imports/barbershop.glb") as PackedScene
	var brecho := load("res://Models/loja_marquise.glb") as PackedScene
	var side_x := -1.6
	var zp := start_z
	for m in [esquina, bar, adega]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), 90, 1.0)
		zp += 1.2
	side_x = 1.6
	zp = start_z
	for m in [mercado, cabeleireiro, brecho]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), -90, 1.0)
		zp += 1.2

# ---------- 3. BORDAS (estrada de terra para a Serra) ----------
func _gerar_bordas_serra() -> void:
	# estrada de terra saindo da Rua I para leste, levando a Serra
	var base_z := oval_center_z + oval_radius + 1.0
	var x := 2.5
	while x <= 6.0:
		# usa road_straight rotacionado 90° como estrada de terra (placeholder)
		_road_at(Vector3(x, 0, base_z), 90)
		x += 1.0
	# alguns props de mato
	var bush := load("res://City/bush.gltf") as PackedScene
	if bush:
		for i in range(6):
			var bx := 3.0 + _rng.randf() * 3.0
			var bz := base_z + _rng.randf_range(-1.5, 1.5)
			_building_at(bush, Vector3(bx, 0, bz), 0, 1.0)

# ---------- 4. ZONA DE TRANSICAO (avenida 4 faixas) ----------
func _gerar_transicao() -> void:
	var av_start := oval_center_z + oval_radius + 4.0
	var av_end := av_start + 4.0
	# avenida (rua larga: 2 pistas de road_straight lado a lado)
	var z := av_start
	while z <= av_end:
		_road_at(Vector3(-0.6, 0, z), 0)
		_road_at(Vector3(0.6, 0, z), 0)
		z += 1.0
	# Posto de abastecimento na divisao
	var posto := load("res://Models/posto_combustivel.glb") as PackedScene
	if posto:
		_ground_at(Vector3(-2.5, 0, av_start))
		_building_at(posto, Vector3(-2.5, 0, av_start), 90, 1.0)
	# Delegacia no meio (modelo US importado)
	var delegacia := load("res://Models/us_imports/police_station.glb") as PackedScene
	if delegacia:
		_ground_at(Vector3(2.5, 0, av_start + 2.0))
		_building_at(delegacia, Vector3(2.5, 0, av_start + 2.0), -90, 0.8)
	# Lanchonete (fast food US), Oficina, Conveniencia (modelo US)
	var lanch := load("res://Models/us_imports/fast_food.glb") as PackedScene
	var oficina := load("res://Models/oficina_mecanica.glb") as PackedScene
	var conveniencia := load("res://Models/us_imports/convenience_store.glb") as PackedScene
	var side_x := -1.6
	var zp := av_start + 0.5
	for m in [lanch, oficina, conveniencia]:
		if m:
			_ground_at(Vector3(side_x, 0, zp))
			_building_at(m, Vector3(side_x, 0, zp), 90, 1.0)
		zp += 1.3

# ---------- 5. CENTRO MODERNO ----------
func _gerar_centro() -> void:
	var center_start := oval_center_z + oval_radius + 9.0
	# ponte/viaduto (placeholder: road_straight)
	var z := center_start
	while z <= center_start + 1.0:
		_road_at(Vector3(0, 0, z), 0)
		z += 1.0
	# Shopping Center (modelo US importado)
	var shopping := load("res://Models/us_imports/shopping_mall.glb") as PackedScene
	if shopping:
		_ground_at(Vector3(0, 0, center_start + 2.0))
		_building_at(shopping, Vector3(0, 0, center_start + 2.0), 0, 0.7)
	# Arranha-ceus (predio apartamentos / hotel) nas laterais
	var predio := load("res://Models/predio_apartamentos.glb") as PackedScene
	var hotel := load("res://Models/hotel.glb") as PackedScene
	if predio:
		_ground_at(Vector3(-3.0, 0, center_start + 2.0))
		_building_at(predio, Vector3(-3.0, 0, center_start + 2.0), 90, 1.0)
	if hotel:
		_ground_at(Vector3(3.0, 0, center_start + 2.0))
		_building_at(hotel, Vector3(3.0, 0, center_start + 2.0), -90, 1.0)
	# Orla/turistico (fonte, monumento, bancos)
	var fonte := load("res://Models/fonte_publica.glb") as PackedScene
	var monumento := load("res://Models/monumento_fim.glb") as PackedScene
	if fonte:
		_ground_at(Vector3(0, 0, center_start + 4.5))
		_building_at(fonte, Vector3(0, 0, center_start + 4.5), 0, 1.0)
	if monumento:
		_ground_at(Vector3(0, 0, center_start + 5.5))
		_building_at(monumento, Vector3(0, 0, center_start + 5.5), 0, 1.0)

# ---------- props gerais ----------
func _gerar_props_geral() -> void:
	# props ao longo da Rua I e avenida
	var bush := load("res://City/bush.gltf") as PackedScene
	var bench := load("res://City/bench.gltf") as PackedScene
	var trash := load("res://City/trash_A.gltf") as PackedScene
	var sinal := load("res://Models/sinal_transito.glb") as PackedScene
	var palmeira := load("res://Models/palmeira.glb") as PackedScene
	var arvore := load("res://Models/arvore_media.glb") as PackedScene
	var start_z := oval_center_z + oval_radius + 0.5
	var end_z := oval_center_z + oval_radius + 9.0
	var z := start_z
	while z <= end_z:
		if _rng.randf() < 0.4 and bush:
			_building_at(bush, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.25 and bench:
			_building_at(bench, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.2 and trash:
			_building_at(trash, Vector3(_rng.randf_range(-2.0, 2.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.15 and sinal:
			_building_at(sinal, Vector3(_rng.randf_range(-2.5, 2.5), 0, z), 0, 1.0)
		if _rng.randf() < 0.12 and palmeira:
			_building_at(palmeira, Vector3(_rng.randf_range(-3.0, 3.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		if _rng.randf() < 0.12 and arvore:
			_building_at(arvore, Vector3(_rng.randf_range(-3.0, 3.0), 0, z + _rng.randf_range(-0.5, 0.5)), 0, 1.0)
		z += 1.5

# ---------- 6. RODOVIA CIRCULAR (BELTWAY) ----------
func _gerar_beltway() -> void:
	# Loop retangular ao redor da cidade, conectando quebrada, centro e colinas.
	var min_x := -9.0
	var max_x := 9.0
	var min_z := -10.0
	var max_z := 14.0
	# borda inferior
	var x := min_x
	while x <= max_x:
		_road_at(Vector3(x, 0, min_z), 0)
		x += 1.0
	# borda superior
	x = min_x
	while x <= max_x:
		_road_at(Vector3(x, 0, max_z), 0)
		x += 1.0
	# borda esquerda
	var z := min_z
	while z <= max_z:
		_road_at(Vector3(min_x, 0, z), 90)
		z += 1.0
	# borda direita
	z = min_z
	while z <= max_z:
		_road_at(Vector3(max_x, 0, z), 90)
		z += 1.0

# ---------- 7. COLINA / MANSAO (ESTILO MULHOLLAND) ----------
func _gerar_colina_mansao() -> void:
	# Estrada sinuosa subindo para o topo da colina (lado oeste).
	var pts := [Vector3(-4.0, 0, 6.0), Vector3(-5.5, 0, 7.5), Vector3(-6.5, 0, 9.0),
				Vector3(-7.0, 0, 10.5), Vector3(-6.0, 0, 11.5)]
	for i in range(pts.size() - 1):
		var a := pts[i]
		var b := pts[i + 1]
		var steps := 4
		for s in range(steps):
			var t := float(s) / float(steps)
			var p := a.lerp(b, t)
			_road_at(p, 0)
	# Mansao no topo
	var mansao := load("res://Models/casarao_comendador.glb") as PackedScene
	if mansao:
		_ground_at(Vector3(-6.0, 0, 11.5))
		_building_at(mansao, Vector3(-6.0, 0, 11.5), 180, 1.2)
	# props de vegetacao na colina
	var arvore := load("res://Models/arvore_media.glb") as PackedScene
	if arvore:
		for i in range(8):
			var px := -7.5 + _rng.randf() * 3.0
			var pz := 8.0 + _rng.randf() * 4.0
			_building_at(arvore, Vector3(px, 0, pz), 0, 1.0)

func _aplicar_texturas_cidade() -> void:
	var script = load("res://Scripts/growside/city_texture_applicator.gd")
	if script == null:
		return
	var aplicador = script.new()
	if aplicador.has_method("aplicar"):
		aplicador.aplicar(self)
	aplicador.free()
