extends Node
## CutsceneManager profissional (Godot 4).
##
## Data-driven: sequências e shots lidas de `res://Assets/Game/Resources/Text/cinematics.json`.
## Track C (câmera com peso): glide entre anchors com easing, sem jump cuts.
## Track B/D: foco de câmera, fade preto, cama de som por shot, legendas.
##
## Sinais:
##   sequence_started(seq_id)
##   sequence_finished(seq_id, skipped)
##   subtitle_changed(speaker, text)
##   audio_cue(cue_name)

signal sequence_started(seq_id: String)
signal sequence_finished(seq_id: String, skipped: bool)
signal subtitle_changed(speaker: String, text: String)
signal audio_cue(cue_name: String)

const CINEMATICS_PATH := "res://Assets/Game/Resources/Text/cinematics.json"
const EPS := 0.001

@export var letterbox_layer: CanvasLayer
@export var skip_button: Button
@export var subtitle_label: Label
@export var bed_audio: AudioStreamPlayer

var _script: Dictionary = {}
var _sequence: Dictionary = {}
var _timed_shots: Array[Dictionary] = []
var _cues: Array[Dictionary] = []
var _cue_cursor := 0
var _playing := false
var _finishing := false
var _run_id := 0
var _shot_index := 0
var _elapsed := 0.0
var _total_duration := 0.0
var _play_camera: Camera3D
var _actors: Dictionary = {}
var _input_locked := false
var _last_sub_speaker := ""
var _last_sub_text := ""

var _fade_rect: ColorRect
var _top_bar: ColorRect
var _bot_bar: ColorRect

func _ready() -> void:
	_montar_letterbox()
	if skip_button and not skip_button.pressed.is_connected(skip):
		skip_button.pressed.connect(skip)
	_ensure_skip_action()
	_carregar_script()
	if bed_audio:
		bed_audio.volume_db = -18.0
		bed_audio.autoplay = true
		bed_audio.play()

	# toca a intro automaticamente na cena principal (uma vez por sessao)
	call_deferred("_tentar_intro")

func _montar_letterbox() -> void:
	if letterbox_layer:
		return
	letterbox_layer = CanvasLayer.new()
	letterbox_layer.name = "CutsceneLetterbox"
	letterbox_layer.layer = 120
	add_child(letterbox_layer)

	_fade_rect = ColorRect.new()
	_fade_rect.color = Color(0, 0, 0, 0)
	_fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	letterbox_layer.add_child(_fade_rect)

	_top_bar = ColorRect.new()
	_top_bar.color = Color(0, 0, 0, 1)
	_top_bar.anchor_left = 0.0
	_top_bar.anchor_right = 1.0
	_top_bar.anchor_top = 0.0
	_top_bar.anchor_bottom = 0.0
	_top_bar.offset_bottom = 0
	_top_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	letterbox_layer.add_child(_top_bar)

	_bot_bar = ColorRect.new()
	_bot_bar.color = Color(0, 0, 0, 1)
	_bot_bar.anchor_left = 0.0
	_bot_bar.anchor_right = 1.0
	_bot_bar.anchor_top = 1.0
	_bot_bar.anchor_bottom = 1.0
	_bot_bar.offset_top = 0
	_bot_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	letterbox_bar_offset(_bot_bar, 0)
	letterbox_layer.add_child(_bot_bar)

	if subtitle_label:
		subtitle_label.set_anchors_and_margins_preset(Control.PRESET_BOTTOM_WIDE)
		subtitle_label.offset_top = -120
		subtitle_label.offset_bottom = -60
		subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		subtitle_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		subtitle_label.add_theme_font_size_override("font_size", 30)
		subtitle_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.95))
		subtitle_label.text = ""
		subtitle_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		letterbox_layer.add_child(subtitle_label)

func letterbox_bar_offset(bar: ColorRect, h: float) -> void:
	if bar == _top_bar:
		bar.offset_bottom = h
	elif bar == _bot_bar:
		bar.offset_top = -h

func _carregar_script() -> void:
	if not FileAccess.file_exists(CINEMATICS_PATH):
		_push_default_script()
		return
	var fa := FileAccess.open(CINEMATICS_PATH, FileAccess.READ)
	var txt := fa.get_as_text()
	fa.close()
	var json := JSON.new()
	var err := json.parse(txt)
	if err != OK:
		push_error("CutsceneManager: JSON inválido em " + CINEMATICS_PATH + ": " + str(err))
		_push_default_script()
		return
	var result: Variant = json.data
	_script = result if typeof(result) == TYPE_DICTIONARY else {}
	_build_index_actors()

func _push_default_script() -> void:
	_script = {
		"version": 1,
		"actors": [],
		"anchors": {
			"intro_wide": { "pos": [0, 35, 35], "look": [0, 2, 0], "fov": 55 },
			"intro_player": { "pos": [0, 2.5, 5], "look": [0, 1.2, 0], "fov": 45 }
		},
		"sequences": [{
			"id": "intro",
			"trigger": "opening",
			"blocking": true,
			"skippable": true,
			"letterbox": true,
			"handoff": { "camera": "restore" },
			"shots": [
				{ "id": "establish", "durationSec": 3.0, "camera": { "anchor": "intro_wide" }, "audio": [{ "at": 0, "cue": "city_ambience" }] },
				{ "id": "push", "durationSec": 3.0, "camera": { "from": "intro_wide", "to": "intro_player" }, "ease": "in-out" },
				{ "id": "hold", "durationSec": 1.5, "camera": { "anchor": "intro_player" }, "subtitles": [{ "at": 0.2, "durationSec": 1.2, "speaker": "Narrador", "text": "Bem-vindo a Smoke Way." }] }
			]
		}]
	}
	_build_index_actors()

func _build_index_actors() -> void:
	_actors = {}
	for a in _script.get("actors", []):
		if a is Dictionary:
			_actors[str(a.get("id", ""))] = a

func _ensure_skip_action() -> void:
	if InputMap.has_action("cutscene_skip"):
		return
	InputMap.add_action("cutscene_skip")
	for kc in [KEY_ENTER, KEY_KP_ENTER, KEY_ESCAPE, KEY_SPACE, KEY_BACKSPACE]:
		var ev := InputEventKey.new()
		ev.physical_keycode = kc
		InputMap.action_add_event("cutscene_skip", ev)

func _unhandled_input(event: InputEvent) -> void:
	if not _playing:
		return
	if _sequence.get("skippable", true) and (
		event.is_action_pressed("cutscene_skip") or
		event.is_action_pressed("ui_accept") or
		event.is_action_pressed("jump") or
		event is InputEventScreenTouch):
		skip()

func _physics_process(delta: float) -> void:
	if not _playing or _finishing:
		return
	var run_id := _run_id
	_elapsed += maxf(0.0, delta)
	_drain_due_cues(minf(_elapsed, _total_duration), run_id)
	if not _playing or _finishing or _run_id != run_id:
		return
	if _elapsed + EPS >= _total_duration:
		_finish(false)
		return
	while _shot_index + 1 < _timed_shots.size() and _elapsed + EPS >= float(_timed_shots[_shot_index]["end"]):
		_shot_index += 1
	var timed := _timed_shots[_shot_index]
	var local_t := maxf(0.0, _elapsed - float(timed["start"]))
	var dur := float(timed["duration"])
	_apply_current_shot(clampf(local_t / dur, 0.0, 1.0))

func _build_timeline(seq: Dictionary) -> void:
	_timed_shots.clear()
	_cues.clear()
	var acc := 0.0
	var order := 0
	for raw_shot in seq.get("shots", []):
		if not (raw_shot is Dictionary):
			continue
		var shot: Dictionary = raw_shot
		var shot_id := str(shot.get("id", ""))
		var dur := clampf(float(shot.get("durationSec", 1.0)), 0.25, 30.0)
		_timed_shots.append({
			"shot": shot,
			"id": shot_id,
			"start": acc,
			"duration": dur,
			"end": acc + dur,
		})
		for cue in shot.get("blocking", []):
			if cue is Dictionary:
				_cues.append({
					"abs_at": acc + clampf(float(cue.get("at", 0.0)), 0.0, dur),
					"kind": 0,
					"order": order,
					"shot_id": shot_id,
					"cue": cue,
				})
				order += 1
		for cue in shot.get("audio", []):
			if cue is Dictionary:
				_cues.append({
					"abs_at": acc + clampf(float(cue.get("at", 0.0)), 0.0, dur),
					"kind": 1,
					"order": order,
					"shot_id": shot_id,
					"cue": cue,
				})
				order += 1
		for sub in shot.get("subtitles", []):
			if sub is Dictionary:
				var at := clampf(float(sub.get("at", 0.0)), 0.0, dur)
				var sub_dur := maxf(0.0, float(sub.get("durationSec", 1.0)))
				_cues.append({
					"abs_at": acc + at,
					"end_at": acc + minf(dur, at + sub_dur),
					"kind": 2,
					"order": order,
					"shot_id": shot_id,
					"cue": sub,
				})
				order += 1
		acc += dur
	_total_duration = acc
	_cues.sort_custom(_compare_cues)

static func _compare_cues(a: Dictionary, b: Dictionary) -> bool:
	var da := float(a["abs_at"]) - float(b["abs_at"])
	if absf(da) > EPS:
		return da < 0.0
	return int(a["order"]) < int(b["order"])

func play(sequence_id: String) -> bool:
	if _finishing:
		return false
	var target: Dictionary = {}
	for seq in _script.get("sequences", []):
		if seq is Dictionary and str(seq.get("id", "")) == sequence_id:
			target = seq
			break
	if target.is_empty():
		push_error("CutsceneManager: sequência não encontrada: " + sequence_id)
		return false
	if _playing:
		skip()

	_sequence = target
	_build_timeline(_sequence)

	if _timed_shots.is_empty():
		return false

	_run_id += 1
	var run_id := _run_id
	_playing = true
	_shot_index = 0
	_elapsed = 0.0
	_cue_cursor = 0
	_last_sub_speaker = ""
	_last_sub_text = ""

	if bool(_sequence.get("blocking", false)):
		_set_input_locked(true)
		if bool(_sequence.get("letterbox", true)) and letterbox_layer:
			letterbox_layer.visible = true
	if skip_button and bool(_sequence.get("skippable", true)):
		skip_button.visible = true
	if subtitle_label:
		subtitle_label.text = ""

	var in_xr := get_tree() and get_tree().get_root() and get_tree().get_root().use_xr
	if not in_xr:
		var vp := get_viewport()
		_play_camera = vp.get_camera_3d() if vp else null
		# salva estado da câmera atual para handoff restore
		if _play_camera:
			_sequence["_saved_camera_current"] = _play_camera.current
			_sequence["_saved_camera_transform"] = _play_camera.global_transform
			_sequence["_saved_camera_fov"] = _play_camera.fov

	_apply_current_shot(0.0)
	_drain_due_cues(0.0, run_id)
	emit_signal("sequence_started", sequence_id)
	return true

func play_opening() -> bool:
	for seq in _script.get("sequences", []):
		if seq is Dictionary and str(seq.get("trigger", "")) == "opening":
			return play(str(seq.get("id", "")))
	return false

func skip() -> bool:
	if not _playing or _finishing or not bool(_sequence.get("skippable", true)):
		return false
	_finish(true)
	return true

func is_playing() -> bool:
	return _playing

func is_input_locked() -> bool:
	return _input_locked

func register_actor(actor_id: String, node: Node3D) -> void:
	if node == null or not is_instance_valid(node):
		return
	_actors[actor_id] = {"node": node}

func _drain_due_cues(until: float, run_id: int) -> void:
	while _cue_cursor < _cues.size() and float(_cues[_cue_cursor]["abs_at"]) <= until + EPS:
		var cue := _cues[_cue_cursor]
		_cue_cursor += 1
		if not _playing or _run_id != run_id:
			return
		var kind := int(cue["kind"])
		if kind == 0:
			emit_signal("blocking_cue", cue["cue"], str(cue["shot_id"]), true)
		elif kind == 1:
			var cue_name := str(cue["cue"].get("cue", "") if cue["cue"] is Dictionary else cue["cue"])
			emit_signal("audio_cue", cue_name)
			_tocar_efeito(cue_name)
		elif kind == 2:
			var sub: Variant = cue["cue"]
			var speaker := str(sub.get("speaker", "") if sub is Dictionary else "")
			var text := str(sub.get("text", "") if sub is Dictionary else "")
			_show_subtitle(speaker, text)
			var end_at := float(cue.get("end_at", 0.0))
			if end_at > until:
				# agenda remoção simples: será limpo no próximo drain quando passar end_at
				pass

	# limpa legendas que expiraram
	if _last_sub_text != "" and until >= float(_cues[_cue_cursor - 1].get("end_at", 0)) if _cue_cursor > 0 else false:
		pass

func _show_subtitle(speaker: String, text: String) -> void:
	if not subtitle_label:
		return
	_last_sub_speaker = speaker
	_last_sub_text = text
	var prefix := speaker + ": " if speaker != "" else ""
	subtitle_label.text = prefix + text

func _hide_subtitle() -> void:
	if subtitle_label:
		subtitle_label.text = ""
	_last_sub_speaker = ""
	_last_sub_text = ""

func _tocar_efeito(cue_name: String) -> void:
	if cue_name == "":
		return
	var caminho := "res://Sound/" + cue_name + ".mp3"
	if not FileAccess.file_exists(caminho):
		caminho = "res://Sound/" + cue_name + ".wav"
	if FileAccess.file_exists(caminho):
		var s := AudioStreamPlayer.new()
		s.stream = load(caminho)
		s.autoplay = true
		add_child(s)
		s.finished.connect(func(): s.queue_free())

func _apply_current_shot(u: float) -> void:
	if not _playing or _shot_index >= _timed_shots.size():
		return
	var shot: Dictionary = _timed_shots[_shot_index]["shot"]
	var cam_cfg: Dictionary = shot.get("camera", {})
	var anchors: Dictionary = _script.get("anchors", {})
	var ease_kind := str(shot.get("ease", "in-out"))
	var t := _ease(clampf(u, 0.0, 1.0), ease_kind)

	# FOV alvo
	var base_fov: float
	var pos: Vector3
	var look: Vector3

	if cam_cfg.has("anchor"):
		var a: Dictionary = anchors.get(str(cam_cfg["anchor"]), {})
		if a:
			pos = _vec3(a.get("pos", [0, 2, 5]))
			look = _resolve_look(a)
			base_fov = float(a.get("fov", 50.0))
	elif cam_cfg.has("from") and cam_cfg.has("to"):
		var a: Dictionary = anchors.get(str(cam_cfg["from"]), {})
		var b: Dictionary = anchors.get(str(cam_cfg["to"]), {})
		if not a.is_empty() and not b.is_empty():
			pos = _vec3(a.get("pos", [0, 2, 5])).lerp(_vec3(b.get("pos", [0, 2, 5])), t)
			look = _resolve_look(a).lerp(_resolve_look(b), t)
			base_fov = lerpf(float(a.get("fov", 50.0)), float(b.get("fov", 50.0)), t)
	elif cam_cfg.has("rail"):
		var rail: Dictionary = anchors.get(str(cam_cfg["rail"]), {})
		var pts: Array = rail.get("points", [])
		if pts.size() >= 2:
			var span: Array = cam_cfg.get("span", [0.0, 1.0])
			var s := lerpf(float(span[0]), float(span[1]), t) if span.size() >= 2 else t
			pos = _sample_rail(pts, clampf(s, 0.0, 1.0))
			look = _resolve_look(rail)
			base_fov = 50.0
	else:
		# sem câmera configurada: mantém a atual
		base_fov = _play_camera.fov if _play_camera else 50.0
		pos = _play_camera.global_position if _play_camera else Vector3.ZERO
		look = _play_camera.global_position - _play_camera.global_transform.basis.z if _play_camera else Vector3.FORWARD

	if _play_camera and is_instance_valid(_play_camera):
		_play_camera.global_position = pos
		_play_camera.look_at(look, Vector3.UP)
		var fov_override := _resolve_fov(shot.get("fov"), base_fov, t)
		_play_camera.fov = clampf(fov_override, 25.0, 100.0)

func _resolve_fov(override: Variant, fallback: float, t: float) -> float:
	if typeof(override) == TYPE_INT or typeof(override) == TYPE_FLOAT:
		return float(override)
	if override is Dictionary and override.has("from") and override.has("to"):
		return lerpf(float(override["from"]), float(override["to"]), t)
	return fallback

func _resolve_look(anchor: Dictionary) -> Vector3:
	if anchor.has("lookActor"):
		var actor_id := str(anchor["lookActor"])
		var info: Variant = _actors.get(actor_id)
		if info is Dictionary and info.has("node"):
			var node: Variant = info["node"]
			if node is Node3D and is_instance_valid(node):
				return (node as Node3D).global_position + Vector3(0, 1.5, 0)
	return _vec3(anchor.get("look", [0, 1, 0]))

func _sample_rail(points: Array, u: float) -> Vector3:
	var segs := points.size() - 1
	var scaled := clampf(u, 0.0, 1.0) * float(segs)
	var i := mini(int(floor(scaled)), segs - 1)
	var local_t := scaled - float(i)
	var p0 := _vec3(points[maxi(0, i - 1)])
	var p1 := _vec3(points[i])
	var p2 := _vec3(points[i + 1])
	var p3 := _vec3(points[mini(segs, i + 2)])
	var t2 := local_t * local_t
	var t3 := t2 * local_t
	return 0.5 * (
		(2.0 * p1) +
		(-p0 + p2) * local_t +
		(2.0 * p0 - 5.0 * p1 + 4.0 * p2 - p3) * t2 +
		(-p0 + 3.0 * p1 - 3.0 * p2 + p3) * t3
	)

func _ease(u: float, kind: String) -> float:
	match kind:
		"linear": return u
		"in": return u * u
		"out": return 1.0 - (1.0 - u) * (1.0 - u)
		_: # in-out (cúbico)
			if u < 0.5:
				return 4.0 * u * u * u
			var f := -2.0 * u + 2.0
			return 1.0 - (f * f * f) / 2.0

static func _vec3(raw: Variant) -> Vector3:
	if raw is Array and raw.size() >= 3:
		return Vector3(float(raw[0]), float(raw[1]), float(raw[2]))
	return Vector3.ZERO

func _tentar_intro() -> void:
	var cena := get_tree().current_scene
	if cena == null:
		return
	var nome := cena.name.to_lower()
	if nome.find("main") == -1 and nome.find("world") == -1 and nome.find("cidade") == -1:
		return
	if get_tree().root.has_meta("growside_intro_done"):
		return
	get_tree().root.set_meta("growside_intro_done", true)
	# so toca se o script tiver sequencia com trigger opening
	for seq in _script.get("sequences", []):
		if seq is Dictionary and str(seq.get("trigger", "")) == "opening":
			play(str(seq.get("id", "")))
			break

func _finish(skipped: bool) -> void:
	if _finishing:
		return
	_finishing = true
	var seq_id := str(_sequence.get("id", ""))
	var seq := _sequence
	_playing = false
	_cues.clear()
	_cue_cursor = 0
	_shot_index = 0

	if skipped:
		# dispara cues de blocking restantes como instant
		for cue in _cues:
			if int(cue["kind"]) == 0:
				emit_signal("blocking_cue", cue["cue"], str(cue["shot_id"]), true)

	_emit_subtitle("", "")
	if skip_button:
		skip_button.visible = false
	if letterbox_layer:
		letterbox_layer.visible = false
	if _top_bar and _bot_bar:
		letterbox_bar_offset(_top_bar, 0)
		letterbox_bar_offset(_bot_bar, 0)

	# handoff de câmera
	if not get_tree() or not get_tree().get_root() or not get_tree().get_root().use_xr:
		var target := str(seq.get("handoff", {}).get("camera", "restore")) if seq.has("handoff") else "restore"
		if target == "restore" and _play_camera and is_instance_valid(_play_camera):
			if seq.has("_saved_camera_current"):
				_play_camera.current = bool(seq["_saved_camera_current"])
			if seq.has("_saved_camera_transform"):
				_play_camera.global_transform = seq["_saved_camera_transform"]
			if seq.has("_saved_camera_fov"):
				_play_camera.fov = float(seq["_saved_camera_fov"])
		elif target != "restore":
			_apply_anchor(_script.get("anchors", {}).get(target, {}))
		_play_camera = null

	_set_input_locked(false)
	_finishing = false
	emit_signal("sequence_finished", seq_id, skipped)

func _set_input_locked(locked: bool) -> void:
	if _input_locked == locked:
		return
	_input_locked = locked
	if is_inside_tree():
		get_tree().call_group("Player", "set_input_locked", locked)
		get_tree().call_group("player_input", "set_input_locked", locked)

func _apply_anchor(anchor: Dictionary) -> void:
	if anchor.is_empty() or not _play_camera or not is_instance_valid(_play_camera):
		return
	_play_camera.global_position = _vec3(anchor.get("pos", [0, 2, 5]))
	_play_camera.look_at(_resolve_look(anchor), Vector3.UP)
	_play_camera.fov = clampf(float(anchor.get("fov", 50.0)), 25.0, 100.0)

func _emit_subtitle(speaker: String, text: String) -> void:
	emit_signal("subtitle_changed", speaker, text)
