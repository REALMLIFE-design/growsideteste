extends Node
## Faccao21Missoes - Integra NPCs da facção 21 nas missões e jobs do jogo.
##
## Este script conecta os 6 tipos de NPC da facção 21 (além do anterior)
## com o sistema de missões, jobs e respect/heat do Growside.

# Tipos de NPC da facção 21 (6 novos tipos, total de 13 tipos de NPC)
var npc_faccao21_types := [
	"faccao21_lider",
	"faccao21_gunner", 
	"faccao21_motorista",
	"faccao21_cozinheiro",
	"faccao21_olheiro",
	"faccao21_comprador",
]

# Missões específicas da facção 21
var missoes_faccao21 := [
	# Missão: coletar taxa de proteção
	{
		"id": "taxa_protencao",
		"titulo": "Taxa de Proteção",
		"descricao": "Coletar a taxa semanal da facção 21. Levar ao seu líder.",
		"recompensa": 120,
		"calor": 5.0,
		"requisitos": [],
		"npc_necessario": "faccao21_lider",
	},
	
	# Missão: entregar arma para o QG
	{
		"id": "entregar_arma",
		"titulo": "Entrega de Arma",
		"descricao": "Entregar uma arma para o estoque da facção 21 no QG.",
		"recompensa": 150,
		"calor": 3.0,
		"requisitos": ["arma:1"],
		"npc_necessario": "faccao21_motorista",
	},
	
	# Missão: procurar armas nas casas
	{
		"id": "procurar_armas",
		"titulo": "Procurar Armas",
		"descricao": "Registrar armas encontradas durante patrulha nas casas da cidade.",
		"recompensa": 90,
		"calor": 2.0,
		"requisitos": [],
		"npc_necessario": "faccao21_olheiro",
	},
	
	# Missão: comprar droga do dealer
	{
		"id": "comprar_droga",
		"titulo": "Compra de Droga",
		"descricao": "Comprar quantidade de droga do dealer da facção 21.",
		"recompensa": 80,
		"calor": 1.0,
		"requisitos": ["dinheiro:500"],
		"npc_necessario": "faccao21_comprador",
	},
	
	# Missão: escolta de dinheiro
	{
		"id": "escolta_dinheiro",
		"titulo": "Escolta de Dinheiro",
		"descricao": "Proteger o carro-forte da facção 21 durante o transporte de dinheiro.",
		"recompensa": 200,
		"calor": 8.0,
		"requisitos": [],
		"npc_necessario": "faccao21_gunner",
	},
]

# Registro de NPCs da facção 21 ativos no jogo
var npc_faccao21_ativos: Array = []

func _ready() -> void:
	# Registrar tipos de NPC da facção 21 no spawner se ainda nao estao
	_registrar_npcs_faccao21()
	push_info("Faccao21Missoes: " + str(missoes_faccao21.size()) + " missões facção 21 registradas.")

func _registrar_npcs_faccao21() -> void:
	# Verifica se os NPCs da facção 21 estao registrados no spawner
	var spawner = get_node_or_null("/root/NPCSpawner")
	if spawner and spawner.has_method("registrar_tipo_npc_faccao21"):
		for tipo in npc_faccao21_types:
			spawner.registrar_tipo_npc_faccao21(tipo)
		push_debug("Faccao21Missoes: NPCs facção 21 registrados no spawner")
	else:
		push_warning("Faccao21Missoes: NPCSpawner nao encontrado ou metodo nao disponivel")

## Aceitar missão da facção 21
func aceitar_missao_faccao21(mesao_id: String) -> Dictionary:
	var missao := {}
	
	for m in missoes_faccao21:
		if str(m["id"]) == str(mesao_id):
			missao = m
			break
	
	if missao.is_empty():
		push_error("Faccao21Missoes: missao nao encontrada: " + mesao_id)
		return {}
	
	# Verificar requisitos
	var requisitos := missao["requisitos"]
	if not _verificar_requisitos(requisitos):
		return {}
	
	# Remover requisitos (ex: consumir droga/arma)
	_aplicar_requisitos(requisitos)
	
	return missao

## Verificar se cumprem requisitos
func _verificar_requisitos(requisitos: Dictionary) -> bool:
	if requisitos.is_empty():
		return true
	
	for req_tipo in requisitos.keys():
		var qtd := int(requisitos[req_tipo])
		
		if req_tipo == "arma":
			if not Player.has_method("get_quantidade_armas"):
				return false
			var qtd_armas := Player.get_quantidade_armas()
			if qtd_armas < qtd:
				return false
				
		elif req_tipo == "dinheiro":
			if not Player.has_method("get_dinheiro"):
				return false
			var dinheiro := Player.get_dinheiro()
			if dinheiro < qtd:
				return false
				
		elif req_tipo == "brisa":
			if not Player.has_method("get_brisa"):
				return false
			var qtd_brisa := Player.get_brisa()
			if qtd_brisa < qtd:
				return false
				
		elif req_tipo == "semente":
			if not Player.has_method("get_sementes"):
				return false
			var qtd_semente := Player.get_sementes()
			if qtd_semente < qtd:
				return false
	
	return true

## Aplicar requisitos (consumir itens)
func _aplicar_requisitos(requisitos: Dictionary) -> void:
	if requisitos.is_empty():
		return
	
	for req_tipo in requisitos.keys():
		var qtd := int(requisitos[req_tipo])
		
		if req_tipo == "arma":
			if Player.has_method("remover_arma"):
				Player.remover_arma(qtd)
		elif req_tipo == "dinheiro":
			if Player.has_method("add_money"):
				Player.add_money(-qtd)
		elif req_tipo == "brisa":
			if Player.has_method("deduz_material"):
				Player.deduz_material("brisa", qtd)
		elif req_tipo == "semente":
			if Player.has_method("deduz_material"):
				Player.deduz_material("semente", qtd)
	
## Cumprir missão da facção 21
func cumprir_missao_faccao21(mesao_id: String) -> int:
	var missao := {}
	
	for m in missoes_faccao21:
		if str(m["id"]) == str(mesao_id):
			missao = m
			break
	
	if missao.is_empty():
		return 0
	
	# Adicionar recompensa
	if Player.has_method("add_money"):
		Player.add_money(int(missao["recompensa"]))
	
	# Adicionar calor
	if Player.has_method("add_calor"):
		Player.add_calor(float(missao["calor"]))
	
	# Adicionar respect
	if Player.has_method("add_respeito"):
		Player.add_respeito(1)
	
	# Registrar ação
	CidadeViva.registrar_acao("missao_faccao21")
	
	push_debug("Faccao21Missoes: Missao '" + missao["titulo"] + "' cumprida - $" + str(int(missao["recompensa"])) + " + respect")
	
	return int(missao["recompensa"])
##

## Listar missões disponíveis da facção 21
func listar_missoes_disponiveis() -> Array:
	var disponiveis := []
	
	for m in missoes_faccao21:
		if _poderia_fazer_missao(m):
			disponiveis.append(m)
	
	return disponiveis

func _poderia_fazer_missao(mesao: Dictionary) -> bool:
	# Verificar se já nao concluiu
	var id := str(mesao["id"])
	# Verificar requisitos
	if not _verificar_requisitos(mesao["requisitos"]):
		return false
	# Verificar se jogador tem nivel/npc necessário
	var npc_necessario := mesao.get("npc_necessario", "")
	if npc_necessario != "":
		# Verifica se existe NPC do tipo necessario na area
		var encontrou := false
		# Busca simples - verificaria na pratica se há NPC do tipo perto
		# Por agora, permite se requisitos atendidos
	pass
	return true
##

## Spawn NPC da facção 21 para missão
func spawn_npc_para_missao(tipo_npc: String, posicao: Vector3) -> Node:
	var packed_path := ""
	
	match tipo_npc:
		"faccao21_lider":
			packed_path = "res://scenes/NPC_Facao21.tscn"
		"faccao21_gunner":
			packed_path = "res://scenes/NPC_Gunner.tscn" || "res://scenes/NPC_Facao21.tscn"
		"faccao21_motorista":
			packed_path = "res://scenes/NPC_Motorista.tscn" || "res://scenes/NPC_Facao21.tscn"
		"faccao21_cozinheiro":
			packed_path = "res://scenes/NPC_Cozinheiro.tscn" || "res://scenes/NPC_Facao21.tscn"
		"faccao21_olheiro":
			packed_path = "res://scenes/NPC_Olheiro.tscn" || "res://scenes/NPC_Facao21.tscn"
		"faccao21_comprador":
			packed_path = "res://scenes/NPC_Comprador_Droga.tscn" || "res://scenes/NPC_Facao21.tscn"
	
	if packed_path == "":
		push_error("Faccao21Missoes: caminho do NPC nao definido: " + tipo_npc)
		return null
	
	var cena := load(packed_path)
	if cena == null:
		push_error("Faccao21Missoes: nao carregou cena do NPC: " + packed_path)
		return null
	
	var inst := cena.instantiate()
	if inst is CharacterBody3D:
		inst.global_position = posicao
		inst.name = "NPC_Faccao21_" + tipo_npc
		get_tree().current_scene.add_child(inst)
		npc_faccao21_ativos.append(inst)
		push_debug("Faccao21Missoes: Spawned NPC faccao21 - " + tipo_npc + " em " + str(posicao))
	
	return inst

func limpar_npcs_faccao21() -> void:
	for npc in npc_faccao21_ativos:
		if is_instance_valid(npc):
			npc.queue_free()
	npc_faccao21_ativos.clear()
	push_debug("Faccao21Missoes: Limpos todos os NPCs faccao21 ativos")