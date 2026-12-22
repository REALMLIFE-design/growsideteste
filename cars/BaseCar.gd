extends VehicleBody3D

const VisualHighPoly = preload("res://Scripts/growside/sportscar_visual.gd")

@export var STEER_SPEED = 3.0
@export var STEER_LIMIT = 0.6
@export var engine_force_value = 80.0
@export var model_hash := ""
@export var is_npc := true
@export var estado_id := ""
var steer_target = 0

@onready var camera = $look/Camera3D
@onready var player_exit = $"Player Exit"
var has_player := false
var cached_ui = null
var combustivel := 0.0
var integridade := {}
var tunagem := {}
var _tick_estado := 0.0

func _ready() -> void:
	add_to_group("vehicles")
	_configurar_veiculo()
	_adicionar_visual_high_poly()
	call_deferred("_aplicar_estado_salvo")

func _adicionar_visual_high_poly() -> void:
	if has_node("SportVisual") or has_node("VisualHighPoly"):
		return
	var visual := Node.new()
	visual.name = "VisualHighPoly"
	visual.set_script(VisualHighPoly)
	add_child(visual)

func _configurar_veiculo() -> void:
	if model_hash.is_empty():
		var nome_carro := name.to_lower()
		for chave in Veiculos.MODELOS:
			if nome_carro.begins_with(str(chave)):
				model_hash = str(chave)
				break
		if model_hash.is_empty():
			model_hash = "sedan"
	if estado_id.is_empty():
		estado_id = model_hash + "_" + str(name)
	for peca in Veiculos.PECAS:
		if not integridade.has(peca):
			integridade[peca] = 1.0
	combustivel = Veiculos.capacidade_tanque(model_hash)
	var rotulo := Label.new()
	rotulo.name = "combustivel"
	rotulo.position = Vector2(20.0, 20.0)
	rotulo.add_theme_font_size_override("font_size", 24)
	var hud := get_node_or_null("Hud")
	if hud != null:
		hud.add_child(rotulo)
	_atualizar_hud()

func _aplicar_estado_salvo() -> void:
	var salvo := Veiculos.estado(estado_id)
	if salvo.is_empty():
		return
	model_hash = str(salvo.get("model_hash", model_hash))
	combustivel = clampf(float(salvo.get("combustivel", combustivel)), 0.0, Veiculos.capacidade_tanque(model_hash))
	integridade = Veiculos._dicionario(salvo.get("integridade", {}))
	tunagem = Veiculos._dicionario(salvo.get("tunagem", {}))
	for peca in Veiculos.PECAS:
		if not integridade.has(peca):
			integridade[peca] = 1.0
	_atualizar_hud()

func _exit_tree() -> void:
	Veiculos.registrar_estado(estado_id, self)
	if Veiculos.carro_ativo == self:
		Veiculos.carro_ativo = null

func toggle_player() -> void:
	has_player = !has_player
	camera.current = has_player
	$Hud.visible = has_player
	if has_player:
		Veiculos.carro_ativo = self
		if get_tree().has_group("Player"):
			var p = get_tree().get_first_node_in_group("Player")
			if p:
				cached_ui = p.ui
	else:
		cached_ui = null
		if Veiculos.carro_ativo == self:
			Veiculos.carro_ativo = null

func _physics_process(delta: float) -> void:
	_tick_estado += delta
	if _tick_estado >= 1.0:
		_tick_estado = 0.0
		Veiculos.registrar_estado(estado_id, self)
	if not has_player:
		return

	var speed_mps = linear_velocity.length()
	traction(speed_mps)
	$Hud/speed.text = str(round(speed_mps * 3.6)) + "  KMPH"
	_atualizar_hud()

	var forward_dir = -global_transform.basis.z
	var fwd_mps = linear_velocity.dot(forward_dir)
	var joystick_active := false
	var ui = cached_ui
	if ui and ui.joystick:
		if ui.joystick.output.length() > 0.05:
			joystick_active = true

	var handling_atual := Veiculos.handling(model_hash, tunagem, integridade)
	var speed_factor = clamp(speed_mps / 30.0, 0.0, 1.0)
	var current_steer_limit = lerp(STEER_LIMIT, STEER_LIMIT * 0.3, speed_factor)
	current_steer_limit *= float(handling_atual["suspensao"])

	var steer_input := 0.0
	if joystick_active:
		steer_input = -ui.joystick.output.x
	else:
		steer_input = Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
	steer_target = steer_input * current_steer_limit

	var forward_input := 0.0
	if joystick_active:
		forward_input = ui.joystick.output.y
	else:
		forward_input = Input.get_action_strength("move_backward") - Input.get_action_strength("move_forward")

	engine_force = 0.0
	brake = 0.0
	var forca_efetiva: float = engine_force_value * float(handling_atual["geral"])
	var frenagem_efetiva: float = 5.0 * float(handling_atual["freios"])
	var sem_combustivel := combustivel <= 0.01

	if sem_combustivel:
		brake = frenagem_efetiva
	elif forward_input < 0:
		if fwd_mps < -1.0:
			brake = frenagem_efetiva
		else:
			if speed_mps < 10.0:
				engine_force = -forca_efetiva * 2.5
			elif speed_mps < 25.0:
				engine_force = -forca_efetiva * 1.5
			else:
				engine_force = -forca_efetiva
	elif forward_input > 0:
		if fwd_mps > 1.0:
			brake = frenagem_efetiva
		else:
			if speed_mps < 10.0:
				engine_force = forca_efetiva * 1.5
			else:
				engine_force = forca_efetiva
	elif speed_mps > 0.5:
		brake = 1.0 * float(handling_atual["freios"])

	if not sem_combustivel and absf(forward_input) > 0.01:
		var rpm := clampf(speed_mps * 180.0 + absf(forward_input) * 2500.0, 0.0, 7000.0)
		combustivel = maxf(0.0, combustivel - Veiculos.consumo(model_hash, forward_input, rpm, is_npc) * delta)
		Veiculos.desgastar(tunagem, integridade, forward_input, delta)

	if Input.is_action_pressed("walk"):
		brake = 10.0 * float(handling_atual["freios"])
		$wheal2.wheel_friction_slip = 0.8
		$wheal3.wheel_friction_slip = 0.8
	else:
		$wheal2.wheel_friction_slip = 3
		$wheal3.wheel_friction_slip = 3

	steering = move_toward(steering, steer_target, STEER_SPEED * float(handling_atual["suspensao"]) * delta)
	_atualizar_hud()

func _atualizar_hud() -> void:
	var rotulo := get_node_or_null("Hud/combustivel")
	if rotulo != null:
		rotulo.text = "COMBUSTIVEL %.1f L | %s" % [combustivel, Veiculos.categoria_modelo(model_hash)]

func abastecer_na_bomba(litros: float = Veiculos.LITROS_POR_GALAO) -> float:
	var estado := {"model_hash": model_hash, "combustivel": combustivel}
	var transferencia := Veiculos.abastecer_bomba(estado, litros)
	combustivel = float(estado["combustivel"])
	Veiculos.registrar_estado(estado_id, self)
	_atualizar_hud()
	return transferencia

func abastecer_com_galao(inventario: Dictionary) -> float:
	var estado := {"model_hash": model_hash, "combustivel": combustivel}
	var transferencia := Veiculos.abastecer_galao(estado, inventario)
	combustivel = float(estado["combustivel"])
	Veiculos.registrar_estado(estado_id, self)
	_atualizar_hud()
	return transferencia

func categoria() -> String:
	return Veiculos.categoria_modelo(model_hash)

func traction(speed) -> void:
	apply_central_force(Vector3.DOWN * speed * 2.0)
