extends Node
## Cutscenes simples em runtime (intro + gatilhos).
## Track C (camera com peso): movimentos suaves ease-in-out, sem jump cuts.

signal cutscene_started(nome: String)
signal cutscene_finished(nome: String)

var _ativa := false
var _layer: CanvasLayer
var _top: ColorRect
var _bot: ColorRect
var _fade: ColorRect
var _label: Label
var _skip := false

func _ready() -> void:
	_montar_ui()
	call_deferred("_tentar_intro")

func _montar_ui() -> void:
	_layer = CanvasLayer.new()
	_layer.name = "CutsceneLayer"
	_layer.layer = 100
	add_child(_layer)

	_fade = ColorRect.new()
	_fade.color = Color(0, 0, 0, 0)
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_fade)

	_top = ColorRect.new()
	_top.color = Color(0, 0, 0, 1)
	_top.anchor_left = 0.0
	_top.anchor_right = 1.0
	_top.anchor_top = 0.0
	_top.anchor_bottom = 0.0
	_top.offset_bottom = 0
	_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_top)

	_bot = ColorRect.new()
	_bot.color = Color(0, 0, 0, 1)
	_bot.anchor_left = 0.0
	_bot.anchor_right = 1.0
	_bot.anchor_top = 1.0
	_bot.anchor_bottom = 1.0
	_bot.offset_top = 0
	_bot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_bot)

	_label = Label.new()
	_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_label.offset_top = -120
	_label.offset_bottom = -60
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.add_theme_font_size_override("font_size", 28)
	_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.95))
	_label.text = ""
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_label)

func _unhandled_input(event: InputEvent) -> void:
	if not _ativa:
		return
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("jump") or event is InputEventScreenTouch:
		_skip = true

func is_active() -> bool:
	return _ativa

func _tentar_intro() -> void:
	var cena := get_tree().current_scene
	if cena == null:
		return
	# so toca intro na cena principal
	var nome := cena.name.to_lower()
	if nome.find("main") == -1 and nome.find("world") == -1 and nome.find("cidade") == -1:
		return
	if GlobalSettings.has_method("get") and GlobalSettings.get("intro_played"):
		return
	# marca como tocada (se existir a prop) via meta segura
	if GlobalSettings.get("intro_played") == null:
		# property pode nao existir; usa meta no settings node
		pass
	# evita repetir na mesma sessao
	if get_tree().root.has_meta("growside_intro_done"):
		return
	get_tree().root.set_meta("growside_intro_done", true)
	await play_intro()

func play_intro() -> void:
	if _ativa:
		return
	_ativa = true
	_skip = false
	var player := _achar_player(get_tree().current_scene)
	_set_player_locked(player, true)
	emit_signal("cutscene_started", "intro")
	await _mostrar_letterbox(true)
	await _fade_to(1.0, 0.4)
	await get_tree().process_frame

	var cena := get_tree().current_scene
	var cam := _achar_camera(cena)
	var player := _achar_player(cena)
	var original_parent = null
	var original_transform := Transform3D.IDENTITY
	var had_cam := cam != null
	var temp_cam: Camera3D = null

	if cam:
		original_parent = cam.get_parent()
		original_transform = cam.global_transform
		cam.current = false
	else:
		temp_cam = Camera3D.new()
		temp_cam.name = "CutsceneCam"
		cena.add_child(temp_cam)
		cam = temp_cam

	cam.current = true
	_label.text = "GROWSIDE"
	await _fade_to(0.0, 0.6)

	# Shot 1: panorama alto da cidade
	var alvo := Vector3.ZERO
	if player:
		alvo = (player as Node3D).global_position
	var p1 := alvo + Vector3(0, 35, 35)
	var l1 := alvo + Vector3(0, 2, 0)
	var p2 := alvo + Vector3(25, 18, -20)
	var l2 := alvo + Vector3(0, 1.5, 0)
	var p3 := alvo + Vector3(-2, 4.5, 8)
	var l3 := alvo + Vector3(0, 1.2, 0)

	await _mover_camera(cam, p1, l1, p2, l2, 3.0)
	if not _skip:
		_label.text = "Bem-vindo a Smoke Way"
		await _mover_camera(cam, p2, l2, p3, l3, 3.0)

	# Shot 2: aproxima do jogador (se houver)
	if player and not _skip:
		_label.text = ""
		var p4 := (player as Node3D).global_transform.origin + Vector3(0, 2.2, 4.0)
		var l4 := (player as Node3D).global_transform.origin + Vector3(0, 1.2, 0)
		await _mover_camera(cam, p3, l3, p4, l4, 2.2)

	await _fade_to(1.0, 0.4)
	_label.text = ""

	# restaura camera
	if had_cam and is_instance_valid(cam):
		cam.global_transform = original_transform
		cam.current = true
	elif temp_cam and is_instance_valid(temp_cam):
		temp_cam.queue_free()

	await _mostrar_letterbox(false)
	await _fade_to(0.0, 0.5)
	_set_player_locked(player, false)
	_ativa = false
	_skip = false
	emit_signal("cutscene_finished", "intro")

func play_simple_cutscene(titulo: String, duracao: float = 2.5) -> void:
	if _ativa:
		return
	_ativa = true
	_skip = false
	emit_signal("cutscene_started", titulo)
	await _mostrar_letterbox(true)
	_label.text = titulo
	await get_tree().create_timer(maxf(0.5, duracao)).timeout
	_label.text = ""
	await _mostrar_letterbox(false)
	_ativa = false
	_skip = false
	emit_signal("cutscene_finished", titulo)

func _mover_camera(cam: Camera3D, from_pos: Vector3, from_look: Vector3, to_pos: Vector3, to_look: Vector3, dur: float) -> void:
	var t := 0.0
	dur = maxf(0.1, dur)
	while t < 1.0:
		if _skip:
			return
		var dt := get_process_delta_time()
		t += dt / dur
		var k := _ease_in_out(clampf(t, 0.0, 1.0))
		var pos := from_pos.lerp(to_pos, k)
		var look := from_look.lerp(to_look, k)
		if is_instance_valid(cam):
			cam.global_position = pos
			cam.look_at(look, Vector3.UP)
		await get_tree().process_frame
	if is_instance_valid(cam):
		cam.global_position = to_pos
		cam.look_at(to_look, Vector3.UP)

func _ease_in_out(t: float) -> float:
	# cubic ease-in-out (suave, sem pulo)
	if t < 0.5:
		return 4.0 * t * t * t
	var f := -2.0 * t + 2.0
	return 1.0 - (f * f * f) / 2.0

func _mostrar_letterbox(mostrar: bool) -> void:
	var h := 70.0 if mostrar else 0.0
	var tw := create_tween()
	tw.set_parallel(true)
	tw.tween_property(_top, "offset_bottom", h, 0.35).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tw.tween_property(_bot, "offset_top", -h, 0.35).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await tw.finished

func _fade_to(alpha: float, dur: float) -> void:
	var tw := create_tween()
	tw.tween_property(_fade, "color:a", alpha, dur).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await tw.finished

func _achar_camera(no: Node) -> Camera3D:
	if no == null:
		return null
	if no is Camera3D:
		return no as Camera3D
	for c in no.get_children():
		var r := _achar_camera(c)
		if r:
			return r
	return null

func _achar_player(no: Node) -> Node:
	if no == null:
		return null
	if no.is_in_group("Player") or no.name.to_lower() == "player":
		return no
	for c in no.get_children():
		var r := _achar_player(c)
		if r:
			return r
	return null

func _set_player_locked(player: Node, locked: bool) -> void:
	if player == null or not is_instance_valid(player):
		return
	player.set_physics_process(not locked)
	player.set_process_input(not locked)
	if player is CharacterBody3D:
		(player as CharacterBody3D).velocity = Vector3.ZERO
