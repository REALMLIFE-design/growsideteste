extends Node
## Ajustes visuais em runtime (mapeando o guia de shaders para Godot 4):
## 04 SSAO, 05 sombras suaves, 10 fog, 11 glow/bloom, 12 ACES tonemap.

func _ready() -> void:
	call_deferred("_aplicar")

func _aplicar() -> void:
	var cena := get_tree().current_scene
	if cena == null:
		return
	var env := _achar_world_env(cena)
	if env and env.environment:
		_configurar_env(env.environment)
	_configurar_luzes(cena)

func _achar_world_env(no: Node) -> WorldEnvironment:
	if no is WorldEnvironment:
		return no as WorldEnvironment
	for c in no.get_children():
		var achou := _achar_world_env(c)
		if achou:
			return achou
	return null

func _configurar_env(e: Environment) -> void:
	# 12 - ACES filmic tonemap
	e.tonemap_mode = Environment.TONE_MAPPER_ACES
	e.tonemap_exposure = 0.95
	e.tonemap_white = 1.0

	# 11 - Bloom/emissive glow
	e.glow_enabled = true
	e.glow_intensity = 0.35
	e.glow_strength = 0.9
	e.glow_bloom = 0.08
	e.glow_blend_mode = Environment.GLOW_BLEND_MODE_SOFTLIGHT
	e.glow_hdr_threshold = 1.0

	# 04 - Ambient Occlusion
	e.ssao_enabled = true
	e.ssao_radius = 1.0
	e.ssao_intensity = 2.0
	e.ssao_detail = 0.5

	# 10 - Fog (leve)
	e.fog_enabled = true
	e.fog_light_color = Color(0.62, 0.68, 0.78)
	e.fog_density = 0.0015
	e.fog_sky_affect = 0.35

	# Ajuste geral
	e.adjustment_enabled = true
	e.adjustment_brightness = 1.0
	e.adjustment_contrast = 1.05
	e.adjustment_saturation = 1.08

func _configurar_luzes(no: Node) -> void:
	if no is DirectionalLight3D:
		var l := no as DirectionalLight3D
		l.shadow_enabled = true
		l.shadow_blur = 1.5
		l.light_energy = 1.1
	if no is MeshInstance3D:
		_aplicar_shader_agua(no as MeshInstance3D)
	for c in no.get_children():
		_configurar_luzes(c)

func _aplicar_shader_agua(mi: MeshInstance3D) -> void:
	var nome: String = (str(mi.name) + " " + (str(mi.get_parent().name) if mi.get_parent() else "")).to_lower()
	if nome.find("water") != -1 or nome.find("agua") != -1 or nome.find("rio") != -1:
		_aplicar_shader(mi, "res://shaders/water.gdshader")
		return
	if nome.find("lamp") != -1 or nome.find("lantern") != -1 or nome.find("poste") != -1:
		_aplicar_shader(mi, "res://shaders/lantern_glow.gdshader")
		if mi.get_node_or_null("AutoLampLight") == null:
			var luz := OmniLight3D.new()
			luz.name = "AutoLampLight"
			luz.light_color = Color(1.0, 0.9, 0.7)
			luz.light_energy = 1.2
			luz.omni_range = 8.0
			luz.position = Vector3(0, 2.2, 0)
			mi.add_child(luz)
		return

func _aplicar_shader(mi: MeshInstance3D, shader_path: String) -> void:
	if mi.mesh == null or mi.mesh.get_surface_count() == 0:
		return
	if not ResourceLoader.exists(shader_path):
		return
	var shader := load(shader_path)
	if shader == null:
		return
	var mat := ShaderMaterial.new()
	mat.shader = shader
	var surfaces := 1
	if mi.mesh:
		surfaces = max(1, mi.mesh.get_surface_count())
	for i in range(surfaces):
		mi.set_surface_override_material(i, mat)
