extends CharacterBody3D

## NPC do Growside com suporte a modelos Sculta (code-first, sem Blender)
## e animação procedural. Mantém compatibilidade com o modelo FBX antigo.

enum State { IDLE, PATROL, CHASE, FLEE, DEAD }
var current_state: State = State.IDLE

@export var walk_speed := 1.0
@export var chase_speed := 2.0
@export var run_speed := 3.0
@export var health := 100
@export var dead_time := 3.0

# Caminho opcional para modelo Sculta (GLB). Se vazio, usa a estrutura antiga (Skeleton3D).
@export var modelo_sculta: String = ""
# Material PBR opcional para texturar o modelo Sculta.
@export var material_npc: Material = null

var navigation_region: NavigationRegion3D
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
# mesh pode ser dentro de Skeleton3D (modelo antigo) ou raiz (modelo Sculta)
@onready var mesh_look: Node3D = $"Mesh Look"
@onready var animations: AnimationPlayer = $AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree

var texture: Texture2D
var mesh: MeshInstance3D
var weapon_holder: BoneAttachment3D

@export var min_money := 50
@export var max_money := 100
@export var attack_damage := 10
@export var attack_range := 2.0
@export var attack_cooldown := 1.2

var attack_timer := 0.0
var path_update_timer := 0.0
var player: CharacterBody3D = null
var weapon_index := 0

# Animação procedural (idle breathing, walk bob, ataque de braço)
var _tempo := 0.0
var _base_y := 0.0
var _ataque_tempo := 0.0  # conta regressivo durante animação de ataque

func _ready() -> void:
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))
	add_to_group("NPC")
	
	player = get_tree().get_first_node_in_group("Player")
	
	# --- Carrega modelo Sculta se definido ---
	if modelo_sculta != "" and ResourceLoader.exists(modelo_sculta):
		_carregar_modelo_sculta()
	else:
		# Estrutura antiga: normal-man-a / Skeleton3D (pode não existir em todas as cenas)
		mesh = get_node_or_null("normal-man-a/Skeleton3D/Mesh") as MeshInstance3D
		if mesh == null:
			mesh = _achar_mesh_inst(self) as MeshInstance3D
		weapon_holder = get_node_or_null("normal-man-a/Skeleton3D/Weapon Holder") as BoneAttachment3D
		if weapon_holder == null:
			weapon_holder = BoneAttachment3D.new()
			weapon_holder.name = "Weapon Holder"
			add_child(weapon_holder)
	
	# garante que mesh_look existe
	if mesh_look == null:
		mesh_look = Node3D.new()
		mesh_look.name = "Mesh Look"
		add_child(mesh_look)
	
	# configura animation tree se existir
	if animation_tree:
		animation_tree.active = true
		animation_tree.anim_player = "AnimationPlayer"
	
	# aplica textura/material
	_aplicar_material()
	
	change_state(State.PATROL)

func _carregar_modelo_sculta() -> void:
	# Carrega o GLB do Sculta e instancia como filha direta do NPC.
	var packed: PackedScene = load(modelo_sculta) as PackedScene
	if packed == null:
		push_error("NPC: não foi possível carregar modelo Sculta: " + modelo_sculta)
		return
	var inst: Node = packed.instantiate()
	if inst is Node3D:
		inst.name = "modelo_sculta"
		add_child(inst)
		# procura MeshInstance3D dentro do instanciado
		var encontrado := _achar_mesh_inst(inst)
		if encontrado:
			mesh = encontrado as MeshInstance3D
		else:
			# se não encontrar mesh, cria um MeshInstance3D vazio como fallback
			mesh = MeshInstance3D.new()
			mesh.name = "Mesh"
			add_child(mesh)
	else:
		push_error("NPC: modelo Sculta não é Node3D")
		return
	
	# cria Weapon Holder como ponto de ancoragem (BoneAttachment3D substituto)
	weapon_holder = BoneAttachment3D.new()
	weapon_holder.name = "Weapon Holder"
	add_child(weapon_holder)

func _achar_mesh_inst(no: Node) -> Node:
	if no is MeshInstance3D:
		return no
	for c in no.get_children():
		var r := _achar_mesh_inst(c)
		if r:
			return r
	return null

func _aplicar_material() -> void:
	if mesh == null:
		return
	if material_npc:
		mesh.set_surface_override_material(0, material_npc)
	elif texture:
		var new_mat := StandardMaterial3D.new()
		new_mat.albedo_texture = texture
		mesh.set_surface_override_material(0, new_mat)

func change_state(new_state: State):
	if current_state == State.DEAD: return
	current_state = new_state
	
	match current_state:
		State.IDLE:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Idle")
		State.PATROL:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Walk")
			set_random_patrol_target()
		State.CHASE:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Run")
		State.FLEE:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Run")
			set_random_patrol_target()
		State.DEAD:
			if animation_tree:
				animation_tree.active = false
			if animations:
				animations.play("DieN")
			if has_node("Health Bar"):
				$"Health Bar".hide()
			call_deferred("_finish_death")

func _physics_process(delta: float):
	if current_state == State.DEAD: return
	
	if attack_timer > 0:
		attack_timer -= delta
	
	if not player or not player.is_inside_tree():
		player = get_tree().get_first_node_in_group("Player")
	
	# animação procedural: idle breathing + walk bob
	_animar_procedural(delta)
	
	match current_state:
		State.IDLE:
			pass
			
		State.PATROL:
			move_along_path(walk_speed, delta)
			
		State.CHASE:
			if player:
				path_update_timer -= delta
				if path_update_timer <= 0:
					path_update_timer = 0.25
					navigation_agent.set_target_position(player.global_transform.origin)
				
				move_along_path(chase_speed, delta)
				
				var dist = position.distance_to(player.position)
				if dist <= attack_range and attack_timer <= 0:
					perform_attack()
					
		State.FLEE:
			move_along_path(run_speed, delta)

func _animar_procedural(delta: float) -> void:
	_tempo += delta
	if mesh == null:
		return
	
	# decai temporizador de ataque
	if _ataque_tempo > 0:
		_ataque_tempo -= delta
	
	if current_state == State.IDLE:
		# breathing sutil no torso
		var breath := sin(_tempo * 2.5) * 0.015
		mesh.scale = Vector3(1.0 + breath * 0.1, 1.0 + breath, 1.0 + breath * 0.1)
		mesh.position.y = _base_y + breath * 0.05
		mesh.rotation.z = 0.0
	elif current_state == State.PATROL or current_state == State.CHASE or current_state == State.FLEE:
		# bob de caminhada
		var speed_factor := 1.0
		if current_state == State.CHASE: speed_factor = 1.5
		if current_state == State.FLEE: speed_factor = 2.0
		var bob := sin(_tempo * 8.0 * speed_factor) * 0.03
		var lean := cos(_tempo * 8.0 * speed_factor) * 0.02
		mesh.position.y = _base_y + bob
		mesh.rotation.z = lean
		mesh.scale = Vector3.ONE
	else:
		mesh.scale = Vector3.ONE
		mesh.position.y = _base_y
		mesh.rotation.z = 0.0
	
	# ANIMAÇÃO DE ATAQUE: movimento de braço soco (quando _ataque_tempo > 0)
	if _ataque_tempo > 0 and weapon_holder:
		var ataque_progress := 1.0 - (_ataque_tempo / attack_cooldown)
		# braço sobe e desce rapidamente (soco)
		var braço_y := sin(ataque_progress * PI) * 0.15
		var braço_z := sin(ataque_progress * PI * 2.0) * 0.05
		# aplica rotação no weapon_holder para simular braço do soco
		weapon_holder.rotation = Vector3(braço_z, 0, braço_y * 0.5)

func move_along_path(speed: float, delta: float):
	var next_pos: Vector3 = navigation_agent.get_next_path_position()
	var new_velocity: Vector3 = position.direction_to(next_pos) * speed
	
	if navigation_agent.avoidance_enabled:
		navigation_agent.velocity = new_velocity
	else:
		_on_velocity_computed(new_velocity)
		
	# Look towards movement direction
	if velocity != Vector3.ZERO:
		var look_target = position - Vector3(velocity.x, 0, velocity.z)
		if not position.is_equal_approx(look_target):
			mesh_look.position = position
			mesh_look.look_at(look_target)
			rotation.y = lerp_angle(rotation.y, mesh_look.rotation.y, delta * 5)
			
	# Dynamic animation updating
	if velocity.length() > 0.05:
		if current_state == State.PATROL:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Walk")
		else:
			if animation_tree:
				animation_tree.set("parameters/Movement/transition_request", "Run")
	else:
		if animation_tree:
			animation_tree.set("parameters/Movement/transition_request", "Idle")

func _on_velocity_computed(safe_velocity: Vector3):
	velocity = safe_velocity
	move_and_slide()

func set_random_patrol_target():
	if not navigation_region: return
	var verts = navigation_region.navigation_mesh.get_vertices()
	if verts.size() > 0:
		navigation_agent.set_target_position(verts[randi_range(0, verts.size() - 1)] * navigation_region.scale.x)

func _on_navigation_agent_3d_navigation_finished():
	if current_state == State.DEAD: return
	
	if current_state == State.FLEE:
		set_random_patrol_target()
	elif current_state == State.PATROL:
		change_state(State.IDLE)
		await get_tree().create_timer(1.0).timeout
		if current_state == State.IDLE: # Check if still idle
			change_state(State.PATROL)

func perform_attack():
	attack_timer = attack_cooldown
	_ataque_tempo = attack_cooldown  # ativa animação de braço do soco
	var is_moving = velocity.length() > 0.1
	var active_anim = animation_tree.get("parameters/IdlePunch/active")
	if weapon_holder and "attacking" in weapon_holder:
		weapon_holder.set("attacking", active_anim or animation_tree.get("parameters/MovePunch/active"))
	
	if has_node("Damage Sound"):
		$"Damage Sound".play()
	
	if is_moving:
		if animation_tree:
			animation_tree.set("parameters/MovePunch/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	else:
		if animation_tree:
			animation_tree.set("parameters/IdlePunch/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
		
	if player and player.has_method("take_damage"):
		player.take_damage(attack_damage)

func take_damage(amount: float) -> void:
	if current_state == State.DEAD: return
	health = max(health - amount, 0)
	
	var hb = $"Health Bar/SubViewport/Control/ProgressBar"
	if hb:
		hb.value = health
	
	if has_node("Damage Sound"):
		$"Damage Sound".play()
	
	if health == 0:
		change_state(State.DEAD)
		return
		
	var flee_threshold := 60
	if health <= flee_threshold:
		change_state(State.FLEE)
	else:
		change_state(State.CHASE)

func _finish_death() -> void:
	if has_node("CollisionShape3D"):
		$CollisionShape3D.disabled = true
	
	if has_node("Death Sound"):
		$"Death Sound".play()
	
	var p = get_tree().get_first_node_in_group("Player")
	if p and p.has_method("add_money"):
		p.add_money(randi_range(min_money, max_money))
		
	await get_tree().create_timer(dead_time).timeout
	queue_free()
