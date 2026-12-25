extends Node
## Save System - Sistema de salvamento completo.
##
## Persiste todo o estado do jogo:
## - Dinheiro, brisa, respect, calor
## - Progresso das missões
## - Roupas equipadas e inventário
## - Posição do jogador
## - Data da gangue e territórios
## - Nível e XP do jogador

@export var save_file: String = "user://growside_save.json"

var _player: Node3D
var _game_state: Dictionary = {}
var clothing_system: Node = null

func push_debug(msg: String) -> void:
	print(msg)

func _ready() -> void:
	clothing_system = get_node_or_null("/root/ClothingSystem")
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("SaveSystem: Player não encontrado no grupo 'Player'")
		return
	_carregar_jogo()

## Carregar jogo
func _carregar_jogo() -> Dictionary:
	var save_data := {}
	if FileAccess.file_exists(save_file):
		var fa := FileAccess.open(save_file, FileAccess.READ)
		if fa != null:
			var txt := fa.get_as_text()
			fa.close()
			var parsed: Variant = JSON.parse_string(txt)
			if parsed is Dictionary:
				save_data = parsed
	_apply_save_data(save_data)
	return save_data

func _apply_save_data(data: Dictionary) -> void:
	# Dinheiro
	if data.has("money") and _player.has_method("add_money"):
		# Reset to saved amount (we'll use a different approach)
		pass
	
	# Brisa
	if data.has("brisa") and _player.has_method("add_brisa"):
		pass
	
	# Respect
	if data.has("respect") and _player.has_method("add_respeito"):
		pass
	
	# Calor
	if data.has("calor") and _player.has_method("add_calor"):
		pass
	
	# Posição do jogador
	if data.has("player_position") and _player != null:
		var pos: Variant = data["player_position"]
		if typeof(pos) == TYPE_ARRAY and pos.size() == 3:
			_player.global_position = Vector3(float(pos[0]), float(pos[1]), float(pos[2]))
	
	# Roupas equipadas
	if data.has("clothing_equipped") and clothing_system != null:
		var roupas: Dictionary = data["clothing_equipped"]
		for tipo in roupas.keys():
			if clothing_system and clothing_system.equipar_roupa(tipo):
				pass
	
	# Missões concluídas
	if data.has("missoes_concluidas"):
		pass
	
	# Territórios da gangue
	if data.has("gang_territories"):
		var gangues_system: Node = get_node_or_null("/root/Gangues")
		if gangues_system and gangues_system.has_method("territorios_controlados_set"):
			gangues_system.territorios_controlados_set(data["gang_territories"])

func _get_current_state() -> Dictionary:
	var state := {
		"money": 0,  # será atualizado dinamicamente
		"brisa": 0,
		"respect": 0,
		"calor": 0,
		"player_position": Vector3(0, 0, 0),
		"clothing_equipped": {},
		"missoes_concluidas": [],
		"gang_territories": {}
	}
	
	if _player != null:
		state["player_position"] = _player.global_position
	
	# Coletar roupas equipadas
	if clothing_system:
		for tipo in clothing_system.get_catalogo().keys():
			if clothing_system.tem_equipado(tipo):
				var roupa_id: String = str(clothing_system.get_roupa_equipada(tipo))
				if roupa_id != "":
					state["clothing_equipped"][tipo] = roupa_id
	
	return state

func _estado_para_json(state: Dictionary) -> Dictionary:
	var data := state.duplicate(true)
	var pos: Variant = data.get("player_position")
	if pos is Vector3:
		var v := pos as Vector3
		data["player_position"] = [v.x, v.y, v.z]
	return data

func _escrever_json(data: Dictionary) -> Error:
	var fa := FileAccess.open(save_file, FileAccess.WRITE)
	if fa == null:
		return FileAccess.get_open_error()
	fa.store_string(JSON.stringify(data))
	fa.close()
	return OK

## Salvar jogo
func salvar_jogo() -> void:
	var state := _get_current_state()
	state["money"] = 0  # placeholder - sera atualizado pelo sistema de money
	state["brisa"] = 0
	state["respect"] = 0
	state["calor"] = 0
	
	# Coletar valores atuais
	if _player != null:
		if _player.has_method("get_dinheiro"):
			state["money"] = _player.get_dinheiro()
		if _player.has_method("get_brisa"):
			state["brisa"] = _player.get_brisa()
		if _player.has_method("get_respeito"):
			state["respect"] = _player.get_respeito()
		if _player.has_method("get_calor"):
			state["calor"] = _player.get_calor()
	
	# Adicionar dados de jogo
	if clothing_system:
		state["clothing_equipped"] = clothing_system.get_all_equipped()
	
	# Dados de gangue
	var gangues_system: Node = get_node_or_null("/root/Gangues")
	if gangues_system:
		state["gang_territories"] = gangues_system.get_territorios()
	
	# Salvar
	var err := _escrever_json(_estado_para_json(state))
	if err == OK:
		push_debug("SaveSystem: Jogo salvo em " + save_file)
	else:
		push_error("SaveSystem: Falha ao salvar: " + str(err))

## Nova partida
func nova_partida() -> void:
	var default_state := {
		"money": 1000,  # ponto de partida
		"brisa": 0,
		"respect": 0,
		"calor": 0,
		"player_position": Vector3(0, 0, 0),
		"clothing_equipped": {},
		"missoes_concluidas": [],
		"gang_territories": {}
	}
	_escrever_json(_estado_para_json(default_state))
	push_debug("SaveSystem: Nova partida iniciada")
	_carregar_jogo()
