extends CanvasLayer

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
@onready var btn_barbearia: Button

 loja_roupas_cena
 loja_roupas_instancia
 barbearia_instancia
@onready var btn_roupas: Button

var loja_roupas_cena
var loja_roupas_instancia

signal enter_car_pressed

func _ready():
	shop.hide()
	setup_sound(self)
	
	# cria botao de loja de roupas se nao existir na cena
	if not has_node("BtnRoupas"):
		btn_roupas = Button.new()
		btn_roupas.name = "BtnRoupas"
		btn_roupas.text = "Roupas"
		btn_roupas.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		btn_roupas.offset_left = -110
		btn_roupas.offset_right = -10
 	# cria botao de barbearia se nao existir na cena
	if not has_node("BtnBarberia"):
		btn_barbearia = Button.new()
		btn_barbearia.name = "BtnBarberia"
		btn_barbearia.text = "Barbearia"
		btn_barbearia.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		btn_barbearia.offset_left = -110
		btn_barbearia.offset_right = -10
		btn_barbearia.offset_top = -50
		btn_barbearia.offset_bottom = -40
		btn_barbearia.pressed.connect(_abrir_barbearia)
		add_child(btn_barbearia)
	else:
		btn_barbearia = $BtnBarberia
		btn_barbearia.pressed.connect(_abrir_barbearia)
		btn_roupas.offset_top = -110
		btn_roupas.offset_bottom = -40
		btn_roupas.pressed.connect(_abrir_loja_roupas)
		add_child(btn_roupas)
	else:
		btn_roupas = $BtnRoupas
		btn_roupas.pressed.connect(_abrir_loja_roupas)
	
	if not DisplayServer.is_touchscreen_available():
		hide_mobile_controls()
	
	# precarrega cena da loja de roupas
	loja_roupas_cena = preload("res://scenes/roupas/LojaRoupas.tscn")

func _abrir_loja_roupas() -> void:

func _abrir_barbearia() -> void:
	if barbearia_instancia:
		barbearia_instancia._fechar_barbearia()
		return
	var clothing_system := get_node_or_null("/root/ClothingSystem")
	if not clothing_system:
		push_error("UI: ClothingSystem nao encontrado como autoload")
		return
	barbearia_instancia = preload("res://Scripts/growside/barber_shop.gd").instantiate()
	add_child(barbearia_instancia)
	barbearia_instancia._abrir_barbearia()
	if loja_roupas_instancia:
		loja_roupas_instancia._fechar_loja()
		return
	var clothing_system := get_node_or_null("/root/ClothingSystem")
	if not clothing_system:
		push_error("UI: ClothingSystem nao encontrado como autoload")
		return
	loja_roupas_instancia = loja_roupas_cena.instantiate()
	add_child(loja_roupas_instancia)
	loja_roupas_instancia._abrir_loja()

func setup_sound(node:Node):
	for x in node.get_children():
		if x is BaseButton: x.pressed.connect($"JdSherbert-UltimateUiSfxPack-Cursor-4".play)
		setup_sound(x)

func set_weapon(index:int):
	for x in weapons.get_child_count(): weapons.get_child(x).visible = x == index
	ammo.visible = index > 1
	reload.visible = index > 1

func set_ammo(bullets:int, mag_size:int): ammo.text = str(bullets) + "/" + str(mag_size)

func buy_weapon(weapon_name:String, count):
	var botao = $Shop/ScrollContainer/VBoxContainer.find_child(weapon_name)
	if botao: botao.hide()
	var icon = weapons.find_child(weapon_name)
	if icon: weapons.move_child(icon, count)

func atualizar_loja_armas():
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

func toggle_shop():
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

func show_game_over():
	var go = $GameOver
	for child in get_children():
		if child != go and child is CanvasItem:
			child.hide()
	if go:
		go.show()

func show_player_controls():
	if DisplayServer.is_touchscreen_available():
		joystick.show()
		attack.show()
		jump.show()
		reload.show()
		switch_weapon.show()
	else:
		# DESKTOP: hide all touch-only controls
		joystick.hide()
		attack.hide()
		jump.hide()
		reload.hide()
		switch_weapon.hide()

func hide_mobile_controls():
	joystick.hide()  # still show joystick
	attack.hide()
	jump.hide()
	reload.hide()
	switch_weapon.hide()
	enter_car_button.hide()

func hide_player_controls():
	joystick.show()  # still show joystick
	attack.hide()
	jump.hide()
	reload.hide()
	switch_weapon.hide()

func _on_enter_car_pressed() -> void:
	emit_signal("enter_car_pressed")

func show_enter_button():
	if enter_car_button:
		enter_car_button.show()

func hide_enter_button():
	if enter_car_button:
		enter_car_button.hide()
