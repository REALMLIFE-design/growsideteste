extends CanvasLayer

## HUD do jogador: arma, municao, dinheiro, vida e controles de toque.
## Os botoes de loja (Roupas e Barbearia) ficam empilhados no canto superior
## esquerdo, abaixo do texto do HUD de grana, para nao cobrir os controles.

const LOJA_ROUPAS_CENA := preload("res://scenes/roupas/LojaRoupas.tscn")
const BARBEARIA_CENA := preload("res://scenes/roupas/Barbearia.tscn")

@onready var car_indicator = $"Car Indicator"
@onready var weapons = $"Weapon Icons"
@onready var ammo = $"Weapon Icons/Ammo"
@onready var attack = $"Touch Controls/Bottom Right/Attack"
@onready var jump = $"Touch Controls/Bottom Right/Jump"
@onready var reload = $"Touch Controls/Bottom Right/Reload"
@onready var switch_weapon = $"Touch Controls/Bottom Right/Switch Weapon"
@onready var shop = $Shop
@onready var money = $Money
@onready var joystick = $"Touch Controls/Virtual Joystick"
@onready var enter_car_button = $"Touch Controls/Bottom Right/Enter Car"

signal enter_car_pressed

var _menu_lojas: VBoxContainer
var _btn_roupas: Button
var _btn_barbearia: Button
var _loja_roupas: CanvasLayer
var _barbearia: CanvasLayer


func _ready() -> void:
	shop.hide()
	_montar_menu_lojas()
	setup_sound(self)

	if not DisplayServer.is_touchscreen_available():
		hide_mobile_controls()


func _montar_menu_lojas() -> void:
	_menu_lojas = VBoxContainer.new()
	_menu_lojas.name = "MenuLojas"
	_menu_lojas.set_anchors_preset(Control.PRESET_TOP_LEFT)
	_menu_lojas.offset_left = 24.0
	_menu_lojas.offset_top = 132.0
	_menu_lojas.offset_right = 164.0
	_menu_lojas.offset_bottom = 236.0
	_menu_lojas.add_theme_constant_override("separation", 8)
	add_child(_menu_lojas)

	_btn_roupas = _criar_botao_loja("BtnRoupas", "Roupas", _abrir_loja_roupas)
	_btn_barbearia = _criar_botao_loja("BtnBarberia", "Barbearia", _abrir_barbearia)


func _criar_botao_loja(nome: String, texto: String, callback: Callable) -> Button:
	var botao := Button.new()
	botao.name = nome
	botao.text = texto
	botao.custom_minimum_size = Vector2(140, 44)
	botao.pressed.connect(callback)
	_menu_lojas.add_child(botao)
	return botao


func _abrir_loja_roupas() -> void:
	if _loja_roupas != null and is_instance_valid(_loja_roupas):
		_loja_roupas._fechar_loja()
		_loja_roupas.queue_free()
		_loja_roupas = null
		return
	if _barbearia != null and is_instance_valid(_barbearia):
		_barbearia._fechar_barbearia()
		_barbearia.queue_free()
		_barbearia = null
	var clothing_system := get_node_or_null("/root/ClothingSystem")
	if clothing_system == null:
		push_error("UI: ClothingSystem nao encontrado como autoload")
		return
	_loja_roupas = LOJA_ROUPAS_CENA.instantiate()
	add_child(_loja_roupas)
	_loja_roupas._abrir_loja()


func _abrir_barbearia() -> void:
	if _barbearia != null and is_instance_valid(_barbearia):
		_barbearia._fechar_barbearia()
		_barbearia.queue_free()
		_barbearia = null
		return
	if _loja_roupas != null and is_instance_valid(_loja_roupas):
		_loja_roupas._fechar_loja()
		_loja_roupas.queue_free()
		_loja_roupas = null
	var clothing_system := get_node_or_null("/root/ClothingSystem")
	if clothing_system == null:
		push_error("UI: ClothingSystem nao encontrado como autoload")
		return
	_barbearia = BARBEARIA_CENA.instantiate()
	add_child(_barbearia)
	_barbearia._abrir_barbearia()


func setup_sound(node: Node) -> void:
	for x in node.get_children():
		if x is BaseButton:
			x.pressed.connect($"JdSherbert-UltimateUiSfxPack-Cursor-4".play)
		setup_sound(x)


func set_weapon(index: int) -> void:
	for x in weapons.get_child_count():
		weapons.get_child(x).visible = x == index
	ammo.visible = index > 1
	reload.visible = index > 1


func set_ammo(bullets: int, mag_size: int) -> void:
	ammo.text = str(bullets) + "/" + str(mag_size)


func buy_weapon(weapon_name: String, count) -> void:
	var botao = $Shop/ScrollContainer/VBoxContainer.find_child(weapon_name)
	if botao:
		botao.hide()
	var icon = weapons.find_child(weapon_name)
	if icon:
		weapons.move_child(icon, count)


func atualizar_loja_armas() -> void:
	var botao_pistola = $Shop/ScrollContainer/VBoxContainer.find_child(ProgressaoDeArmas.PISTOLA)
	if botao_pistola:
		var liberada: bool = ProgressaoDeArmas.desbloqueada(ProgressaoDeArmas.PISTOLA)
		botao_pistola.disabled = not liberada or not botao_pistola.visible
		var motivo := ProgressaoDeArmas.motivo_bloqueio(ProgressaoDeArmas.PISTOLA) if not liberada else ""
		botao_pistola.text = "  %s - %d%s" % [ProgressaoDeArmas.nome_exibicao(ProgressaoDeArmas.PISTOLA), int(ProgressaoDeArmas.dados(ProgressaoDeArmas.PISTOLA)["preco"]), (" — " + motivo) if not motivo.is_empty() else ""]
	var botao_fuzil = $Shop/ScrollContainer/VBoxContainer.find_child(ProgressaoDeArmas.FUZIL)
	if botao_fuzil:
		var player = get_tree().get_first_node_in_group("Player")
		var compradas: Array = player.purchases if player else []
		var liberada_fuzil: bool = ProgressaoDeArmas.desbloqueada(ProgressaoDeArmas.FUZIL, compradas)
		botao_fuzil.disabled = not liberada_fuzil or not botao_fuzil.visible
		var motivo_fuzil := ProgressaoDeArmas.motivo_bloqueio(ProgressaoDeArmas.FUZIL, compradas) if not liberada_fuzil else ""
		botao_fuzil.text = "  %s - %d%s" % [ProgressaoDeArmas.nome_exibicao(ProgressaoDeArmas.FUZIL), int(ProgressaoDeArmas.dados(ProgressaoDeArmas.FUZIL)["preco"]), (" — " + motivo_fuzil) if not motivo_fuzil.is_empty() else ""]


func toggle_shop() -> void:
	atualizar_loja_armas()
	if shop.visible:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		Engine.time_scale = 1
		shop.hide()
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		Engine.time_scale = 0
		shop.show()


func update_health_bar(current: float, maximum: float) -> void:
	var hb = $HealthBar
	if hb and hb is ProgressBar:
		hb.max_value = maximum
		hb.value = current


func show_game_over() -> void:
	var go = $GameOver
	for child in get_children():
		if child != go and child is CanvasItem:
			child.hide()
	if go:
		go.show()


func show_player_controls() -> void:
	if DisplayServer.is_touchscreen_available():
		joystick.show()
		attack.show()
		jump.show()
		reload.show()
		switch_weapon.show()
	else:
		# Desktop: esconde os controles de toque.
		joystick.hide()
		attack.hide()
		jump.hide()
		reload.hide()
		switch_weapon.hide()


func hide_mobile_controls() -> void:
	joystick.hide()
	attack.hide()
	jump.hide()
	reload.hide()
	switch_weapon.hide()
	enter_car_button.hide()


func hide_player_controls() -> void:
	joystick.show()
	attack.hide()
	jump.hide()
	reload.hide()
	switch_weapon.hide()


func _on_enter_car_pressed() -> void:
	emit_signal("enter_car_pressed")


func show_enter_button() -> void:
	if enter_car_button:
		enter_car_button.show()


func hide_enter_button() -> void:
	if enter_car_button:
		enter_car_button.hide()
