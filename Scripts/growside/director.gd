extends Node
## Director (4 tracks) aplicado ao jogo (Godot 4).
## Track A: movimento/camera com easing e lag (suaviza a camera do jogo).
## Track B: luz focal quente + ambiente frio.
## Track C: camera com peso (breathing de FOV, dolly/lag suave, sem salto).
## Track D: cama de som/ambiente com nivel controlado.

@export var camera_lerp_speed: float = 4.0
@export var camera_look_ahead: float = 0.10
@export var camera_lag: float = 6.0 # velocidade de acompanhamento da camera alvo
@export var focal_warm: Color = Color(1.0, 0.88, 0.72)
@export var ambient_cool: Color = Color(0.45, 0.55, 0.70)
@export var bed_volume_db: float = -14.0

# Trauma-based screen shake (Track C)
@export var shake_trauma: float = 0.0
var _shake_decay: float = 2.0 # trauma por segundo

var _cam: Camera3D
var _bed: AudioStreamPlayer
var _cam_target_pos: Vector3
var _cam_has_target := false

func _ready() -> void:
	call_deferred("_setup")

func _setup() -> void:
	var cena := get_tree().current_scene
	if cena == null:
		return
	_cam = _achar_camera(cena)
	if _cam:
		_cam_target_pos = _cam.global_position
		_cam_has_target = true
	_aplicar_luz_focal(cena)
	_setup_bed()

func _process(delta: float) -> void:
	# Track C: breathing sutil de FOV (camera nunca parada)
	var t := float(Time.get_ticks_msec()) / 1000.0
	var breath := sin(t * 0.7) * 0.35
	var target_fov := 70.0 + breath

	# decai trauma do shake
	if shake_trauma > 0.0:
		shake_trauma = maxf(0.0, shake_trauma - _shake_decay * delta)

	if _cam == null or not is_instance_valid(_cam):
		var cena := get_tree().current_scene
		if cena:
			_cam = _achar_camera(cena)
			if _cam:
				_cam_target_pos = _cam.global_position
				_cam_has_target = true
		return

	# aplica breathing
	_cam.fov = lerpf(_cam.fov, target_fov, clampf(delta * camera_lerp_speed * 0.5, 0.0, 1.0))

	# camera lag: segue suavemente uma posicao alvo (se definida por gameplay)
	if _cam_has_target:
		_cam.global_position = _cam.global_position.lerp(_cam_target_pos, clampf(delta * camera_lag, 0.0, 1.0))

	# shake por trauma (offset aleatorio proporcional ao trauma quadrado)
	if shake_trauma > 0.01:
		var mag := shake_trauma * shake_trauma * 0.6
		var ox := randf_range(-1.0, 1.0) * mag
		var oy := randf_range(-1.0, 1.0) * mag
		_cam.global_position += Vector3(ox, oy, 0.0)
		_cam_target_pos += Vector3(ox, oy, 0.0) # mantem o alvo compensado

func add_shake(trauma: float) -> void:
	# chama isso em colisoes, tiros, explosoes (0.0 a 1.0)
	shake_trauma = clampf(shake_trauma + trauma, 0.0, 1.0)

func set_camera_target(pos: Vector3) -> void:
	_cam_target_pos = pos
	_cam_has_target = true

func _achar_camera(no: Node) -> Camera3D:
	if no == null:
		return null
	if no is Camera3D:
		return no as Camera3D
	for c in no.get_children():
		var achou := _achar_camera(c)
		if achou:
			return achou
	return null

func _aplicar_luz_focal(no: Node) -> void:
	# Track B: direcao, quente no focal, ambiente frio.
	if no is DirectionalLight3D:
		var l := no as DirectionalLight3D
		l.light_color = focal_warm
		l.light_energy = 1.15
		l.shadow_enabled = true
	if no is WorldEnvironment and (no as WorldEnvironment).environment:
		var e: Environment = (no as WorldEnvironment).environment
		e.ambient_light_color = ambient_cool
		e.ambient_light_energy = 0.35
	for c in no.get_children():
		_aplicar_luz_focal(c)

func _setup_bed() -> void:
	# Track D: cama de ambiente em nivel baixo, primeiro som cedo.
	if not ResourceLoader.exists("res://Sound/ambience-city-daytime-birds-traffic-61955.mp3"):
		return
	_bed = AudioStreamPlayer.new()
	_bed.name = "DirectorBed"
	_bed.stream = load("res://Sound/ambience-city-daytime-birds-traffic-61955.mp3")
	_bed.volume_db = bed_volume_db
	_bed.autoplay = true
	add_child(_bed)
	var t := Timer.new()
	t.one_shot = true
	t.wait_time = 0.08
	t.timeout.connect(func():
		if _bed and not _bed.playing:
			_bed.play())
	add_child(t)
	t.start()
