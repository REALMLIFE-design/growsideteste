extends Node

const SETTINGS_PATH = "user://settings.cfg"

var shadows_enabled: bool = false
var use_sky_shader: bool = false
var master_volume: float = 1.0
var hud_transparencia: float = 0.55
var hud_tamanho: float = 1.0
var hud_auto_esconder: bool = false
var language: String = "pt"

func _ready():
	load_settings()

func load_settings():
	var config = ConfigFile.new()
	if config.load(SETTINGS_PATH) == OK:
		shadows_enabled = config.get_value("Video", "shadows_enabled", false)
		use_sky_shader = config.get_value("Video", "use_sky_shader", false)
		master_volume = config.get_value("Audio", "master_volume", 1.0)
		hud_transparencia = config.get_value("HUD", "transparencia", 0.55)
		hud_tamanho = config.get_value("HUD", "tamanho", 1.0)
		hud_auto_esconder = config.get_value("HUD", "auto_esconder", false)
		language = str(config.get_value("Game", "language", "pt"))
	else:
		# Defaults for mobile
		shadows_enabled = false
		use_sky_shader = false
		master_volume = 1.0
		hud_transparencia = 0.55
		hud_tamanho = 1.0
		hud_auto_esconder = false
		language = "pt"

func save_settings():
	var config = ConfigFile.new()
	config.set_value("Video", "shadows_enabled", shadows_enabled)
	config.set_value("Video", "use_sky_shader", use_sky_shader)
	config.set_value("Audio", "master_volume", master_volume)
	config.set_value("HUD", "transparencia", hud_transparencia)
	config.set_value("HUD", "tamanho", hud_tamanho)
	config.set_value("HUD", "auto_esconder", hud_auto_esconder)
	config.set_value("Game", "language", language)
	config.save(SETTINGS_PATH)
