extends Node
## Director (4 tracks) aplicado ao jogo (Godot 4).
## Track A: movimento com easing/suavizacao (camera/objetos vivos).
## Track B: luz focal quente + ambiente frio.
## Track C: camera com peso (lag/lead suave, sem salto).
## Track D: cama de som/ambiente com nivel controlado.

@export var camera_lerp_speed: float = 4.0 # 0.25s approx response
@export var camera_look_ahead: float = 0.10 # 10% lead
@export var focal_warm: Color = Color(1.0, 0.88, 0.72)
@export var ambient_cool: Color = Color(0.45, 0.55, 0.70)
@export var bed_volume_db: float = -14.0

var _cam: Camera3D
var _bed: AudioStreamPlayer

func _ready() -> void:
	call_deferred("_setup")

func _setup() -> void:
	var cena := get_tree().current_scene
	if cena == null:
		return
	_cam = _achar_camera(cena)
	_aplicar_luz_focal(cena)
	_setup_bed()

func _process(delta: float) -> void:
	# Track C: camera com peso (suaviza FOV/offset sutil, sem brigar com a camera do jogo)
	if _cam == null or not is_instance_valid(_cam):
		var cena := get_tree().current_scene
		if cena:
			_cam = _achar_camera(cena)
		return
	# breathing sutil de FOV (nunca parado), ease suave
	var t := float(Time.get_ticks_msec()) / 1000.0
	var breath := sin(t * 0.7) * 0.35
	var target_fov := 70.0 + breath
	_cam.fov = lerpf(_cam.fov, target_fov, clampf(delta * camera_lerp_speed * 0.5, 0.0, 1.0))

func _achar_camera(no: Node) -> Camera3D:
	if no is Camera3D:
		return no as Camera3D
	for c in no.get_children():
		var achou := _achar_camera(c)
		if achou:
			return achou
	return null

func _aplicar_luz_focal(no: Node) -> void:
	# Track B: uma direcao, quente no focal, ambiente frio.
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
	# Track D: cama de ambiente em nivel baixo (-14 dB), primeiro som cedo.
	if not ResourceLoader.exists("res://Sound/ambience-city-daytime-birds-traffic-61955.mp3"):
		return
	_bed = AudioStreamPlayer.new()
	_bed.name = "DirectorBed"
	_bed.stream = load("res://Sound/ambience-city-daytime-birds-traffic-61955.mp3")
	_bed.volume_db = bed_volume_db
	_bed.autoplay = true
	add_child(_bed)
	# garante inicio cedo
	var t := Timer.new()
	t.one_shot = true
	t.wait_time = 0.08
	t.timeout.connect(func():
		if _bed and not _bed.playing:
			_bed.play())
	add_child(t)
	t.start()
