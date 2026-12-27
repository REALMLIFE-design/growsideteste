extends CanvasLayer

@onready var main_menu = $MainMenu
@onready var options_menu = $OptionsMenu
@onready var shadows_toggle = $OptionsMenu/VBoxContainer/HBoxShadows/ShadowsToggle
@onready var shader_toggle = $OptionsMenu/VBoxContainer/HBoxShader/ShaderToggle
@onready var volume_slider = $OptionsMenu/VBoxContainer/HBoxVolume/VolumeSlider

@onready var fade_transition = $FadeTransition
@onready var fade_anim = $FadeTransition/AnimationPlayer
@onready var fade_timer = $FadeTransition/FadeTimer

var button_type = ""

func _ready() -> void:
	_montar_botao_creditos()
	_montar_tela_creditos()
	if has_node("OptionsMenu"):
		shadows_toggle.button_pressed = GlobalSettings.shadows_enabled
		shader_toggle.button_pressed = GlobalSettings.use_sky_shader
		volume_slider.value = GlobalSettings.master_volume
	
	if has_node("FadeTransition"):
		fade_transition.visible = true
		fade_anim.play("fade_out")
		fade_timer.timeout.connect(_on_fade_timer_timeout)

func _on_start_game_pressed() -> void:
	button_type = "start"
	fade_transition.visible = true
	fade_anim.play("fade_in")
	fade_timer.start()

func _on_options_pressed() -> void:
	button_type = "options"
	fade_transition.visible = true
	fade_anim.play("fade_in")
	fade_timer.start()

func _on_quit_pressed() -> void:
	button_type = "quit"
	fade_transition.visible = true
	fade_anim.play("fade_in")
	fade_timer.start()

func _on_shadows_toggled(toggled_on: bool) -> void:
	GlobalSettings.shadows_enabled = toggled_on

func _on_shader_toggled(toggled_on: bool) -> void:
	GlobalSettings.use_sky_shader = toggled_on

func _on_volume_changed(value: float) -> void:
	GlobalSettings.master_volume = value

func _on_apply_pressed() -> void:
	GlobalSettings.save_settings()
	button_type = "main_menu"
	fade_transition.visible = true
	fade_anim.play("fade_in")
	fade_timer.start()

var _tela_creditos: CanvasLayer

func _montar_botao_creditos() -> void:
	if not has_node("MainMenu/VBoxContainer"):
		return
	var vbc := $MainMenu/VBoxContainer
	var btn := Button.new()
	btn.text = "Creditos"
	btn.pressed.connect(_mostrar_creditos)
	vbc.add_child(btn)

func _montar_tela_creditos() -> void:
	_tela_creditos = CanvasLayer.new()
	_tela_creditos.layer = 90
	_tela_creditos.visible = false
	add_child(_tela_creditos)

	var fundo := ColorRect.new()
	fundo.color = Color(0, 0, 0, 0.85)
	fundo.set_anchors_preset(Control.PRESET_FULL_RECT)
	_tela_creditos.add_child(fundo)

	var caixa := VBoxContainer.new()
	caixa.set_anchors_preset(Control.PRESET_CENTER)
	caixa.offset_left = -300.0
	caixa.offset_right = 300.0
	caixa.offset_top = -200.0
	caixa.offset_bottom = 200.0
	fundo.add_child(caixa)

	var titulo := Label.new()
	titulo.text = "CREDITOS"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 32)
	caixa.add_child(titulo)

	var texto := Label.new()
	texto.text = "GROWSIDE\n\nBase GTA-Mobile (MIT) por Manik Sharma.\nTodo conteudo GROWSIDE e proprio.\n\nMusica: BRISA FM (sintetizada) + sua playlist local."
	texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	caixa.add_child(texto)

	var btn := Button.new()
	btn.text = "Voltar"
	btn.pressed.connect(_esconder_creditos)
	caixa.add_child(btn)

func _mostrar_creditos() -> void:
	if _tela_creditos:
		_tela_creditos.visible = true

func _esconder_creditos() -> void:
	if _tela_creditos:
		_tela_creditos.visible = false

func _on_fade_timer_timeout() -> void:
	if button_type == "start":
		get_tree().change_scene_to_file("res://scenes/Main.tscn")
	elif button_type == "options":
		main_menu.hide()
		options_menu.show()
		fade_anim.play("fade_out")
	elif button_type == "main_menu":
		options_menu.hide()
		main_menu.show()
		fade_anim.play("fade_out")
	elif button_type == "quit":
		get_tree().quit()
