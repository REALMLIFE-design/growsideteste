extends Node
## Faccao21Missoes - Integra NPCs da facção 21 nas missões e jobs do jogo.
##
## Este script conecta os 6 tipos de NPC da facção 21 (além do anterior)
## com o sistema de missões, jobs e respect/heat do Growside.

func push_debug(msg: String) -> void:
	print(msg)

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
	# Juntar as missoes dos arquetipos com as missoes base da faccao 21
	missoes_faccao21.append_array(missoes_arquetipos_faccao21)
	# Registrar tipos de NPC da facção 21 no spawner se ainda nao estao
	_registrar_npcs_faccao21()
	print("Faccao21Missoes: " + str(missoes_faccao21.size()) + " missões facção 21 registradas.")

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
	var requisitos: Array = missao["requisitos"]
	if not _verificar_requisitos(requisitos):
		return {}
	
	# Remover requisitos (ex: consumir droga/arma)
	_aplicar_requisitos(requisitos)
	
	return missao

func _separar_requisito(req: Variant) -> Array:
	var partes := str(req).split(":")
	var tipo := partes[0]
	var qtd := int(partes[1]) if partes.size() > 1 else 1
	return [tipo, qtd]

## Verificar se cumprem requisitos
func _verificar_requisitos(requisitos: Array) -> bool:
	if requisitos.is_empty():
		return true
	
	var player := get_tree().get_first_node_in_group("Player")
	for req in requisitos:
		var par := _separar_requisito(req)
		var req_tipo: String = par[0]
		var qtd: int = par[1]
		
		if req_tipo == "arma":
			if player == null or not player.has_method("get_quantidade_armas"):
				return false
			var qtd_armas: int = int(player.get_quantidade_armas())
			if qtd_armas < qtd:
				return false
				
		elif req_tipo == "dinheiro":
			if player == null or not player.has_method("get_dinheiro"):
				return false
			var dinheiro: int = int(player.get_dinheiro())
			if dinheiro < qtd:
				return false
				
		elif req_tipo == "brisa":
			if player == null or not player.has_method("get_brisa"):
				return false
			var qtd_brisa: int = int(player.get_brisa())
			if qtd_brisa < qtd:
				return false
				
		elif req_tipo == "semente":
			if player == null or not player.has_method("get_sementes"):
				return false
			var qtd_semente: int = int(player.get_sementes())
			if qtd_semente < qtd:
				return false
	
	return true

## Aplicar requisitos (consumir itens)
func _aplicar_requisitos(requisitos: Array) -> void:
	if requisitos.is_empty():
		return
	
	var player := get_tree().get_first_node_in_group("Player")
	if player == null:
		return
	for req in requisitos:
		var par := _separar_requisito(req)
		var req_tipo: String = par[0]
		var qtd: int = par[1]
		
		if req_tipo == "arma":
			if player.has_method("remover_arma"):
				player.remover_arma(qtd)
		elif req_tipo == "dinheiro":
			if player.has_method("add_money"):
				player.add_money(-qtd)
		elif req_tipo == "brisa":
			if player.has_method("deduz_material"):
				player.deduz_material("brisa", qtd)
		elif req_tipo == "semente":
			if player.has_method("deduz_material"):
				player.deduz_material("semente", qtd)
	
## Cumprir missão da facção 21
func cumprir_missao_faccao21(mesao_id: String) -> int:
	var missao := {}
	
	for m in missoes_faccao21:
		if str(m["id"]) == str(mesao_id):
			missao = m
			break
	
	if missao.is_empty():
		return 0
	
	var player := get_tree().get_first_node_in_group("Player")
	if player == null:
		return 0
	
	# Adicionar recompensa
	if player.has_method("add_money"):
		player.add_money(int(missao["recompensa"]))
	
	# Adicionar calor
	if player.has_method("add_calor"):
		player.add_calor(float(missao["calor"]))
	
	# Adicionar respect
	if player.has_method("add_respeito"):
		player.add_respeito(1)
	
	# Registrar ação
	var cidade_viva := get_node_or_null("/root/CidadeViva")
	if cidade_viva and cidade_viva.has_method("registrar_acao"):
		cidade_viva.registrar_acao("missao_faccao21")
	
	push_debug("Faccao21Missoes: Missao '" + str(missao["titulo"]) + "' cumprida - $" + str(int(missao["recompensa"])) + " + respect")
	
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
	var npc_necessario: String = str(mesao.get("npc_necessario", ""))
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
			packed_path = "res://scenes/NPC_Gunner.tscn"
		"faccao21_motorista":
			packed_path = "res://scenes/NPC_Motorista.tscn"
		"faccao21_cozinheiro":
			packed_path = "res://scenes/NPC_Cozinheiro.tscn"
		"faccao21_olheiro":
			packed_path = "res://scenes/NPC_Olheiro.tscn"
		"faccao21_comprador":
			packed_path = "res://scenes/NPC_Comprador_Droga.tscn"
	
	if packed_path == "" or not ResourceLoader.exists(packed_path):
		packed_path = "res://scenes/NPC_Facao21.tscn"
	if not ResourceLoader.exists(packed_path):
		push_error("Faccao21Missoes: cena do NPC nao encontrada para: " + tipo_npc)
		return null
	
	var cena: Variant = load(packed_path)
	if cena == null:
		push_error("Faccao21Missoes: nao carregou cena do NPC: " + packed_path)
		return null
	
	var inst: Node = cena.instantiate()
	if inst is CharacterBody3D:
		var corpo := inst as CharacterBody3D
		corpo.global_position = posicao
		corpo.name = "NPC_Faccao21_" + tipo_npc
		get_tree().current_scene.add_child(corpo)
		npc_faccao21_ativos.append(corpo)
		push_debug("Faccao21Missoes: Spawned NPC faccao21 - " + tipo_npc + " em " + str(posicao))
	
	return inst

func limpar_npcs_faccao21() -> void:
	for npc in npc_faccao21_ativos:
		if is_instance_valid(npc):
			npc.queue_free()
	npc_faccao21_ativos.clear()
	push_debug("Faccao21Missoes: Limpos todos os NPCs faccao21 ativos")

# --- MISSÕES ARQUETIPOS ---

var missoes_arquetipos_faccao21 := [
	{"id": "loud_1", "titulo": "Atacar Vitrines", "descricao": "Quebrar vitrines comerciais na área central para causar pânico e distrair a polícia.", "recompensa": 180, "calor": 10.0, "requisitos": [], "npc_necessario": "faccao21_gunner"},
	{"id": "loud_2", "titulo": "Tiroteio no Banco", "descricao": "Iniciar um tiroteio ousado em um banco da cidade, levar o dinheiro e fugir.", "recompensa": 300, "calor": 15.0, "requisitos": ['arma:2'], "npc_necessario": "faccao21_gunner"},
	{"id": "loud_3", "titulo": "Bombardeio de Ponto", "descricao": "Destruir o ponto de venda de drogas da facção rival usando fogo pesado.", "recompensa": 250, "calor": 12.0, "requisitos": ['brisa:3'], "npc_necessario": "faccao21_gunner"},
	{"id": "coringa_1", "titulo": "Golpe do Cartas Marcadas", "descricao": "Manipular um jogo de altas apostas para roubar fichas dos oponentes sem ser detectado.", "recompensa": 150, "calor": 4.0, "requisitos": [], "npc_necessario": "faccao21_olheiro"},
	{"id": "coringa_2", "titulo": "Assalto a Correios", "descricao": "Furtar o caminhão de correios e pegar as encomendas com valores elevados.", "recompensa": 280, "calor": 9.0, "requisitos": ['arma:1'], "npc_necessario": "faccao21_motorista"},
	{"id": "coringa_3", "titulo": "Diversão Pessoal", "descricao": "Criar caos na cidade para entretenimento próprio, deixando mensagens enigmáticas.", "recompensa": 100, "calor": 6.0, "requisitos": [], "npc_necessario": "faccao21_comprador"},
	{"id": "connor_1", "titulo": "Rastrear Financiamento", "descricao": "Seguir o rastro financeiro de uma operação ilegal até a fonte principal.", "recompensa": 130, "calor": 3.0, "requisitos": ['brisa:2'], "npc_necessario": "faccao21_olheiro"},
	{"id": "connor_2", "titulo": "Proteção de Denunciante", "descricao": "Levar um denunciante seguro até o local designado sem que seja capturado.", "recompensa": 160, "calor": 2.0, "requisitos": [], "npc_necessario": "faccao21_lider"},
	{"id": "connor_3", "titulo": "Infiltração na Concorrência", "descricao": "Infiltrar a operação rival e roubar seus documentos sigilosos.", "recompensa": 220, "calor": 5.0, "requisitos": ['arma:1', 'dinheiro:200'], "npc_necessario": "faccao21_gunner"},
	{"id": "levi_1", "titulo": "Formação de Cerco", "descricao": "Cerque um alvo usando formação tática adequada, cortando rotas de fuga.", "recompensa": 140, "calor": 4.0, "requisitos": [], "npc_necessario": "faccao21_gunner"},
	{"id": "levi_2", "titulo": "Defesa de Território", "descricao": "Defender o território da facção 21 contra ataque de facção rival.", "recompensa": 170, "calor": 6.0, "requisitos": ['brisa:1'], "npc_necessario": "faccao21_gunner"},
	{"id": "levi_3", "titulo": "Operação de Elite", "descricao": "Executar uma missão de alta precisão com formação militar organizada.", "recompensa": 350, "calor": 8.0, "requisitos": ['arma:2', 'brisa:3'], "npc_necessario": "faccao21_lider"},
	{"id": "levi_4", "titulo": "Cerco Total", "descricao": "Cerque o alvo principal usando todas as rotas de fuga possíveis, impedindo qualquer escape.", "recompensa": 200, "calor": 8.0, "requisitos": ['arma:2', 'brisa:2'], "npc_necessario": "faccao21_lider"},
	{"id": "dylan_1", "titulo": "Fuga Expressa", "descricao": "Transportar um pacote valioso através da cidade em menos de 5 minutos.", "recompensa": 120, "calor": 3.0, "requisitos": [], "npc_necessario": "faccao21_motorista"},
	{"id": "dylan_2", "titulo": "Corrida de Motos", "descricao": "Participar de uma corrida ilegal de motos pelas ruas da cidade.", "recompensa": 110, "calor": 2.0, "requisitos": ['moto:1'], "npc_necessario": "faccao21_motorista"},
	{"id": "dylan_3", "titulo": "Troca Rápida", "descricao": "Realizar uma troca de armas ou drogas em movimento, sem parar.", "recompensa": 130, "calor": 3.0, "requisitos": ['arma:1'], "npc_necessario": "faccao21_comprador"},
	{"id": "dylan_4", "titulo": "Fuga Extrema", "descricao": "Transportar um pacote valioso através da cidade em menos de 3 minutos, evadindo da polícia.", "recompensa": 150, "calor": 4.0, "requisitos": ['moto:1'], "npc_necessario": "faccao21_motorista"},
	{"id": "extratro_1", "titulo": "Resgate de Rebanho", "descricao": "Resgatar um rebanho de ovelhas que foi sequestrado por bandidos rivais.", "recompensa": 100, "calor": 1.0, "requisitos": [], "npc_necessario": "faccao21_lider"},
	{"id": "extratro_2", "titulo": "Liquidar Testemunhas", "descricao": "Eliminar todas as testemunhas que puderam ver um crime ser cometido.", "recompensa": 200, "calor": 12.0, "requisitos": ['arma:2'], "npc_necessario": "faccao21_gunner"},
	{"id": "extratro_3", "titulo": "Contrabando Noturno", "descricao": "Contrabandear mercadorias ilegalmente através das fronteiras da cidade à noite.", "recompensa": 250, "calor": 8.0, "requisitos": ['dinheiro:300'], "npc_necessario": "faccao21_comprador"},
	{"id": "extratro_4", "titulo": "Resgate de Reféns", "descricao": "Resgatar reféns mantidos por facção rival em um cativeiro secreto.", "recompensa": 300, "calor": 10.0, "requisitos": ['arma:2', 'brisa:2'], "npc_necessario": "faccao21_lider"},
	{"id": "extratro_5", "titulo": "Invasão de Mansão", "descricao": "Invadir a mansão de um alvo de alto patrimônio e levar valores e documentos.", "recompensa": 350, "calor": 15.0, "requisitos": ['arma:3'], "npc_necessario": "faccao21_gunner"},
	{"id": "extratro_6", "titulo": "Controle de Turf", "descricao": "Tomar controle de um território rival e pintar a marca da facção 21.", "recompensa": 150, "calor": 5.0, "requisitos": [], "npc_necessario": "faccao21_lider"},
	{"id": "extratro_7", "titulo": "Negócio Duplo", "descricao": "Realizar um negócio suspeito com informações conflitantes.", "recompensa": 220, "calor": 6.0, "requisitos": ['brisa:1', 'dinheiro:150'], "npc_necessario": "faccao21_olheiro"},
	{"id": "extratro_8", "titulo": "Desmantelar Operação", "descricao": "Infiltrar e desmantelar uma operação ilegal da facção rival.", "recompensa": 280, "calor": 10.0, "requisitos": ['arma:2', 'brisa:2'], "npc_necessario": "faccao21_gunner"},
]
