extends CanvasLayer

## Menu de pause do GROWSIDE: ESC abre e fecha, pausa a arvore do jogo e
## oferece continuar, opcao rapida de volume,
## salvar e sair para o menu principal ou sair do jogo.
## PROCESS_MODE_ALWAYS para continuar respondendo com a arvore pausada.

var _painel: ColorRect
var _aberto := false


func _ready() -> void:
	layer = 90
	process_mode = Node.PROCESS_MODE_ALWAYS
	_painel = ColorRect.new()
	_painel.color = Color(0.0, 0.0, 0.0, 0.65)
	_painel.set_anchors_preset(Control.PRESET_FULL_RECT)
	_painel.visible = false
	add_child(_painel)

	var caja := VBoxContainer.new()
	caja.set_anchors_preset(Control.PRESET_CENTER)
	caja.offset_left = -180.0
	caja.offset_top = -230.0
	caja.offset_right = 180.0
	caja.offset_bottom = 230.0
	caja.add_theme_constant_override("separation", 12)
	_painel.add_child(caja)

	var titulo := Label.new()
	titulo.text = "PAUSA"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 48)
	caja.add_child(titulo)

	caja.add_child(_botao("Continuar", _continuar))
	caja.add_child(_slider("Volume", GlobalSettings.master_volume, _on_volume))
	caja.add_child(_botao("Salvar e Sair para o Menu", _sair_para_menu))
	caja.add_child(_botao("Sair do Jogo", _sair_do_jogo))


func _botao(texto: String, callback: Callable) -> Button:
	var b := Button.new()
	b.text = texto
	b.pressed.connect(callback)
	return b


func _slider(rotulo: String, valor: float, callback: Callable) -> VBoxContainer:
	var box := VBoxContainer.new()
	var label := Label.new()
	label.text = rotulo
	box.add_child(label)
	var slider := HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.05
	slider.value = valor
	slider.value_changed.connect(callback)
	box.add_child(slider)
	return box


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_alternar()


func _alternar() -> void:
	_aberto = not _aberto
	_painel.visible = _aberto
	get_tree().paused = _aberto


func _continuar() -> void:
	_aberto = false
	_painel.visible = false
	get_tree().paused = false


func _on_volume(v: float) -> void:
	GlobalSettings.master_volume = v
	GlobalSettings.save_settings()


func _salvar_tudo() -> void:
	var cena = get_tree().current_scene
	if cena != null:
		var caderninho = cena.get_node_or_null("Caderninho")
		if caderninho != null:
			caderninho.salvar()
	var player = get_tree().get_first_node_in_group("Player")
	if player != null and player.has_method("save_game"):
		player.save_game()


func _sair_para_menu() -> void:
	_salvar_tudo()
	_continuar()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _sair_do_jogo() -> void:
	_salvar_tudo()
	get_tree().paused = false
	get_tree().quit()
