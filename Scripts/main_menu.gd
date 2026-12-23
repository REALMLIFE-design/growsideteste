extends CanvasLayer

const SAVE_DO_JOGO := "user://growside_save.json"
const CENA_DO_JOGO := "res://scenes/Main.tscn"

@onready var main_menu = $MainMenu
@onready var options_menu = $OptionsMenu
@onready var shadows_toggle = $OptionsMenu/VBoxContainer/HBoxShadows/ShadowsToggle
@onready var shader_toggle = $OptionsMenu/VBoxContainer/HBoxShader/ShaderToggle
@onready var volume_slider = $OptionsMenu/VBoxContainer/HBoxVolume/VolumeSlider

@onready var fade_transition = $FadeTransition
@onready var fade_anim = $FadeTransition/AnimationPlayer
@onready var fade_timer = $FadeTransition/FadeTimer

var button_type = ""
var _carregando_jogo := false
var _loading_label: Label
var _palco_tempo := 0.0
var _camera_palco: Camera3D
var _levi: Node3D

func _ready() -> void:
	_camera_palco = get_node_or_null("Background/SubViewportContainer/SubViewport/Camera3D") as Camera3D
	_levi = get_node_or_null("Levi") as Node3D
	var tem_save := FileAccess.file_exists(SAVE_DO_JOGO)
	$MainMenu/VBoxContainer/Continue.visible = tem_save
	$MainMenu/VBoxContainer/Start.visible = not tem_save
	$MainMenu/VBoxContainer/Config.visible = true
	if has_node("OptionsMenu"):
		shadows_toggle.button_pressed = GlobalSettings.shadows_enabled
		shader_toggle.button_pressed = GlobalSettings.use_sky_shader
		volume_slider.value = GlobalSettings.master_volume
	
	if has_node("FadeTransition"):
		fade_transition.visible = true
		fade_anim.play("fade_out")
		if not fade_timer.timeout.is_connected(_on_fade_timer_timeout):
			fade_timer.timeout.connect(_on_fade_timer_timeout)

func _process(delta: float) -> void:
	# Palco vivo: deriva lenta da camera e respiracao do Levi (nada roboticamente parado).
	_palco_tempo += delta
	if _camera_palco:
		_camera_palco.position.x = sin(_palco_tempo * 0.25) * 0.12
		_camera_palco.position.y = 1.55 + sin(_palco_tempo * 0.4) * 0.02
	if _levi:
		_levi.rotation.y = sin(_palco_tempo * 0.6) * 0.05

func _on_start_game_pressed() -> void:
	if _carregando_jogo:
		return
	button_type = "start"
	fade_transition.visible = true
	fade_anim.play("fade_in")
	fade_timer.start()

func _on_continue_pressed() -> void:
	_on_start_game_pressed()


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

func _on_fade_timer_timeout() -> void:
	match button_type:
		"start":
			_carregar_jogo()
		"options":
			main_menu.hide()
			options_menu.show()
			fade_anim.play("fade_out")
		"main_menu":
			options_menu.hide()
			main_menu.show()
			fade_anim.play("fade_out")
		"quit":
			get_tree().quit()

# Carrega a cena do jogo em segundo plano (com progresso) para nao congelar o menu.
func _carregar_jogo() -> void:
	if _carregando_jogo:
		return
	_carregando_jogo = true
	_mostrar_carregando("Carregando...")
	var erro := ResourceLoader.load_threaded_request(CENA_DO_JOGO)
	if erro != OK:
		# Sem suporte a thread: tenta o caminho sincrono.
		_trocar_para_o_jogo()
		return
	while true:
		var progresso: Array = []
		var status := ResourceLoader.load_threaded_get_status(CENA_DO_JOGO, progresso)
		match status:
			ResourceLoader.THREAD_LOAD_IN_PROGRESS:
				if progresso.size() > 0:
					_mostrar_carregando("Carregando... %d%%" % int(progresso[0] * 100.0))
				await get_tree().process_frame
			ResourceLoader.THREAD_LOAD_LOADED:
				var cena: PackedScene = ResourceLoader.load_threaded_get(CENA_DO_JOGO)
				var erro_troca := get_tree().change_scene_to_packed(cena)
				if erro_troca != OK:
					_falha_ao_carregar("Falha ao abrir o jogo (%s)." % error_string(erro_troca))
				return
			_:
				# Falhou em thread: tenta sincrono (pode ser mais lento).
				_trocar_para_o_jogo()
				return

func _trocar_para_o_jogo() -> void:
	var erro := get_tree().change_scene_to_file(CENA_DO_JOGO)
	if erro != OK:
		_falha_ao_carregar("Falha ao carregar o jogo (%s)." % error_string(erro))

func _falha_ao_carregar(mensagem: String) -> void:
	push_error(mensagem)
	_carregando_jogo = false
	button_type = ""
	_mostrar_carregando(mensagem)
	if fade_anim:
		fade_anim.play("fade_out")
	await get_tree().create_timer(5.0).timeout
	_mostrar_carregando("", false)

func _mostrar_carregando(mensagem: String, mostrar: bool = true) -> void:
	if _loading_label == null:
		_loading_label = Label.new()
		_loading_label.set_anchors_preset(Control.PRESET_FULL_RECT)
		_loading_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_loading_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_loading_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_loading_label.add_theme_font_size_override("font_size", 40)
		_loading_label.add_theme_color_override("font_color", Color.WHITE)
		add_child(_loading_label)
	_loading_label.text = mensagem
	_loading_label.visible = mostrar
