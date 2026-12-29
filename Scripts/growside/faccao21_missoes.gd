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
var Player

func _ready() -> void:
	# Registrar tipos de NPC da facção 21 no spawner se ainda nao estao
	_registrar_npcs_faccao21()
	Player = get_tree().get_first_node_in_group("Player")
	push_warning("Faccao21Missoes: " + str(missoes_faccao21.size()) + " missões facção 21 registradas.")

func _registrar_npcs_faccao21() -> void:
	# Verifica se os NPCs da facção 21 estao registrados no spawner
	var spawner = get_node_or_null("/root/NPCSpawner")
	if spawner and spawner.has_method("registrar_tipo_npc_faccao21"):
		for tipo in npc_faccao21_types:
			spawner.registrar_tipo_npc_faccao21(tipo)
		push_warning("Faccao21Missoes: NPCs facção 21 registrados no spawner")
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
	var requisitos = missao["requisitos"]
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
			var qtd_armas = Player.get_quantidade_armas()
			if qtd_armas < qtd:
				return false
				
		elif req_tipo == "dinheiro":
			if not Player.has_method("get_dinheiro"):
				return false
			var dinheiro = Player.get_dinheiro()
			if dinheiro < qtd:
				return false
				
		elif req_tipo == "brisa":
			if not Player.has_method("get_brisa"):
				return false
			var qtd_brisa = Player.get_brisa()
			if qtd_brisa < qtd:
				return false
				
		elif req_tipo == "semente":
			if not Player.has_method("get_sementes"):
				return false
			var qtd_semente = Player.get_sementes()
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
	# CidadeViva.registrar_acao("missao_faccao21")
	
	push_warning("Faccao21Missoes: Missao '" + missao["titulo"] + "' cumprida - $" + str(int(missao["recompensa"])) + " + respect")
	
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
			packed_path = "res://scenes/NPC_Gunner.tscn"
		"faccao21_motorista":
			packed_path = "res://scenes/NPC_Motorista.tscn"
		"faccao21_cozinheiro":
			packed_path = "res://scenes/NPC_Cozinheiro.tscn"
		"faccao21_olheiro":
			packed_path = "res://scenes/NPC_Olheiro.tscn"
		"faccao21_comprador":
			packed_path = "res://scenes/NPC_Comprador_Droga.tscn"
	
	if packed_path == "":
		push_error("Faccao21Missoes: caminho do NPC nao definido: " + tipo_npc)
		return null
	
	var cena := load(packed_path)
	if cena == null:
		push_error("Faccao21Missoes: nao carregou cena do NPC: " + packed_path)
		return null
	
	var inst = cena.instantiate()
	if inst is CharacterBody3D:
		inst.global_position = posicao
		inst.name = "NPC_Faccao21_" + tipo_npc
		get_tree().current_scene.add_child(inst)
		npc_faccao21_ativos.append(inst)
		push_warning("Faccao21Missoes: Spawned NPC faccao21 - " + tipo_npc + " em " + str(posicao))
	
	return inst

func limpar_npcs_faccao21() -> void:
	for npc in npc_faccao21_ativos:
		if is_instance_valid(npc):
			npc.queue_free()
	npc_faccao21_ativos.clear()
	push_warning("Faccao21Missoes: Limpos todos os NPCs faccao21 ativos")

# --- MISSÕES ARQUETIPOS ---

# ===========================================
# ARQUETIPO: LOUD (Operações barulhentas, alto perfil)
# ===========================================

# Missão Loud 1: Atirar em vitrines
# {
# 	"id": "loud_1",
# 	"titulo": "Atacar Vitrines",
# 	"descricao": "Quebrar vitrines comerciais na área central para causar pânico e distrair a polícia.",
# 	"recompensa": 180,
# 	"calor": 10.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Loud 2: Tiroteio em banco
# {
# 	"id": "loud_2",
# 	"titulo": "Tiroteio no Banco",
# 	"descricao": "Iniciar um tiroteio ousado em um banco da cidade, levar o dinheiro e fugir.",
# 	"recompensa": 300,
# 	"calor": 15.0,
# 	"requisitos": ["arma:2"],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Loud 3: Bombardamento de ponto de drogas
# {
# 	"id": "loud_3",
# 	"titulo": "Bombardeio de Ponto",
# 	"descricao": "Destruir o ponto de venda de drogas da facção rival usando fogo pesado.",
# 	"recompensa": 250,
# 	"calor": 12.0,
# 	"requisitos": ["brisa:3"],
# 	"npc_necessario": "faccao21_gunner",
# },

# ===========================================
# ARQUETIPO: CORINGA (Caótico, golpes sujos, imprevisível)
# ===========================================

# Missão Coringa 1: Golpe doCartas Marcadas
# {
# 	"id": "coringa_1",
# 	"titulo": "Golpe do Cartas Marcadas",
# 	"descricao": "Manipular uma jogo de alta apostas para roubar fichas dos oponentes sem ser detectado.",
# 	"recompensa": 150,
# 	"calor": 4.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_olheiro",
# },

# Missão Coringa 2: Assalto a Correios
# {
# 	"id": "coringa_2",
# 	"titulo": "Assalto a Correios",
# 	"descricao": "Furtar o caminhão de correios e pegar as encomias com valores elevados.",
# 	"recompensa": 280,
# 	"calor": 9.0,
# 	"requisitos": ["arma:1"],
# 	"npc_necessario": "faccao21_motorista",
# },

# Missão Coringa 3: Diversão Pessoal
# {
# 	"id": "coringa_3",
# 	"titulo": "Diversão Pessoal",
# 	"descricao": "Criar caos na cidade para entretenimento próprio, deixando mensagens enigmáticas.",
# 	"recompensa": 100,
# 	"calor": 6.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_comprador",
# },

# ===========================================
# ARQUETIPO: CONNOR (Investigação, sigilo, proteger a verdade)
# ===========================================

# Missão Connor 1: Rastrear Financiamento
# {
# 	"id": "connor_1",
# 	"titulo": "Rastrear Financiamento",
# 	"descricao": "Seguir o rastro financeiro de uma operação ilegal até a fonte principal.",
# 	"recompensa": 130,
# 	"calor": 3.0,
# 	"requisitos": ["brisa:2"],
# 	"npc_necessario": "faccao21_olheiro",
# },

# Missão Connor 2: Proteção de Denunciante
# {
# 	"id": "connor_2",
# 	"titulo": "Proteção de Denunciante",
# 	"descricao": "Levar um denunciante seguro até o local designado sem que seja capturado.",
# 	"recompensa": 160,
# 	"calor": 2.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Connor 3: Infiltrão na Concorrência
# {
# 	"id": "connor_3",
# 	"titulo": "Infiltrão na Concorrência",
# 	"descricao": "Infiltrar a operação rival e roubar seus documentos sigilosos.",
# 	"recompensa": 220,
# 	"calor": 5.0,
# 	"requisitos": ["arma:1", "dinheiro:200"],
# 	"npc_necessario": "faccao21_gunner",
# },

# ===========================================
# ARQUETIPO: LEVI (Tática, formação, defesa posicional)
# ===========================================

# Missão Levi 1: Formação de Cerco
# {
# 	"id": "levi_1",
# 	"titulo": "Formação de Cerco",
# 	"descricao": "Cerque um alvo usando formação tática adequada, cortando rotas de fuga.",
# 	"recompensa": 140,
# 	"calor": 4.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Levi 2: Defesa de Território
# {
# 	"id": "levi_2",
# 	"titulo": "Defesa de Território",
# 	"descricao": "Defender o território da facção 21 contra ataque de facção rival.",
# 	"recompensa": 170,
# 	"calor": 6.0,
# 	"requisitos": ["brisa:1"],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Levi 3: Operação de Elite
# {
# 	"id": "levi_3",
# 	"titulo": "Operação de Elite",
# 	"descricao": "Executar uma missão de alta precisão com formação militar organizada.",
# 	"recompensa": 350,
# 	"calor": 8.0,
# 	"requisitos": ["arma:2", "brisa:3"],
# 	"npc_necessario": "faccao21_lider",
# },

# ===========================================
# ARQUETIPO: DYLAN (Velocidade, ação rápida, fugas)
# ===========================================

# Missão Dylan 1: Fuga Expressa
# {
# 	"id": "dylan_1",
# 	"titulo": "Fuga Expressa",
# 	"descricao": "Transportar um pacote valioso através da cidade em menos de 5 minutos.",
# 	"recompensa": 120,
# 	"calor": 3.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_motorista",
# },

# Missão Dylan 2: Corrida de Motos
# {
# 	"id": "dylan_2",
# 	"titulo": "Corrida de Motos",
# 	"descricao": "Participar de uma corrida ilegal de motos pelas ruas da cidade.",
# 	"recompensa": 110,
# 	"calor": 2.0,
# 	"requisitos": ["moto:1"],
# 	"npc_necessario": "faccao21_motorista",
# },

# Missão Dylan 3: Troca Rápida
# {
# 	"id": "dylan_3",
# 	"titulo": "Troca Rápida",
# 	"descricao": "Realizar uma troca de armas ou drogas em movimento, sem parar.",
# 	"recompensa": 130,
# 	"calor": 3.0,
# 	"requisitos": ["arma:1"],
# 	"npc_necessario": "faccao21_comprador",
# },

# ===========================================
# MISSÕES ADICIONAIS DIVERSAS
# ===========================================

# Missão Extra 1: Resgate de Rebanho
# {
# 	"id": "extratro_1",
# 	"titulo": "Resgate de Rebanho",
# 	"descricao": "Resgatar um rebanho de ovelhas que foi sequestrado por bandores rivais.",
# 	"recompensa": 100,
# 	"calor": 1.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Extra 2: Liquidar Testemunhas
# {
# 	"id": "extratro_2",
# 	"titulo": "Liquidar Testemunhas",
# 	"descricao": "Eliminar todas as testemunhas que puderam ver um crime ser cometido.",
# 	"recompensa": 200,
# 	"calor": 12.0,
# 	"requisitos": ["arma:2"],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Extra 3: Contrabando Noturno
# {
# 	"id": "extratro_3",
# 	"titulo": "Contrabando Noturno",
# 	"descricao": "Contrabandear mercadorias ilegalmente através das fronteiras da cidade à noite.",
# 	"recompensa": 250,
# 	"calor": 8.0,
# 	"requisitos": ["dinheiro:300"],
# 	"npc_necessario": "faccao21_comprador",
# },

# Missão Extra 4: Resgate de Reféns
# {
# 	"id": "extratro_4",
# 	"titulo": "Resgate de Reféns",
# 	"descricao": "Resgatar reféns mantidos por facção rival em um cativeiro secreto.",
# 	"recompensa": 300,
# 	"calor": 10.0,
# 	"requisitos": ["arma:2", "brisa:2"],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Extra 5: Invasão de Mansão
# {
# 	"id": "extratro_5",
# 	"titulo": "Invasão de Mansão",
# 	"descricao": "Invadir a mansão de um alvo de alto patrimônio e levar valores e documentos.",
# 	"recompensa": 350,
# 	"calor": 15.0,
# 	"requisitos": ["arma:3"],
# 	"npc_necessario": "faccao21_gunner",
# },

# Missão Extra 6: Controle de Turf
# {
# 	"id": "extratro_6",
# 	"titulo": "Controle de Turf",
# 	"descricao": "Tomar controle de um território rival e pintar a marca da facção 21.",
# 	"recompensa": 150,
# 	"calor": 5.0,
# 	"requisitos": [],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Extra 7: Negócio Sujo
# {
# 	"id": "extratro_8",
# 	"titulo": "Negócio Sujo",
# 	"descricao": "Realizar um acordo comercial duvidoso com um fornecedor pouco confiável.",
# 	"recompensa": 180,
# 	"calor": 4.0,
# 	"requisitos": ["brisa:1", "dinheiro:100"],
# 	"npc_necessario": "faccao21_olheiro",
# },	"titulo": "Desmantelar Operaão",
# 	"descricao": "Infiltrar e desmantelar uma operação ilegal da facção rival.",
# 	"recompensa": 280,
# 	"calor": 10.0,
# 	"requisitos": ["arma:2", "brisa:2"],
# 	"npc_necessario": "faccao21_gunner",
# },

# ('two regular missions here';)
# 'two regular missions here';\n# Fechando o array de missões


# Missão Táctica Final: Cerco Total
# {
# 	"id": "levi_4",
# 	"titulo": "Cerco Total",
# 	"descricao": "Cerque o alvo principal usando todas as rotas de fuga possíveis, impedindo qualquer escape.",
# 	"recompensa": 200,
# 	"calor": 8.0,
# 	"requisitos": ["arma:2", "brisa:2"],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Dylan: Fuga Extrema
# {
# 	"id": "dylan_4",
# 	"titulo": "Fuga Extrema",
# 	"descricao": "Transportar um pacote valioso através da cidade em menos de 3 minutos, evadindo da polícia.",
# 	"recompensa": 150,
# 	"calor": 4.0,
# 	"requisitos": ["moto:1"],
# 	"npc_necessario": "faccao21_motorista",
# }


# Missão Táctica Final: Cerco Total
# {
# 	"id": "levi_4",
# 	"titulo": "Cerco Total",
# 	"descricao": "Cerque o alvo principal usando todas as rotas de fuga possíveis, impedindo qualquer escape.",
# 	"recompensa": 200,
# 	"calor": 8.0,
# 	"requisitos": ["arma:2", "brisa:2"],
# 	"npc_necessario": "faccao21_lider",
# },

# Missão Dylan: Fuga Extrema
# {
# 	"id": "dylan_4",
# 	"titulo": "Fuga Extrema",
# 	"descricao": "Transportar um pacote valioso através da cidade em menos de 3 minutos, evadindo da polícia.",
# 	"recompensa": 150,
# 	"calor": 4.0,
# 	"requisitos": ["moto:1"],
# 	"npc_necessario": "faccao21_motorista",
# }


# Missão Extra 8: Desmantelar Operaão
# {
# 	"titulo": "Desmantelar Operaão",
# 	"descricao": "Infiltrar e desmantelar uma operação ilegal da facção rival.",
# 	"recompensa": 280,
# 	"calor": 10.0,
# 	"requisitos": ["arma:2", "brisa:2"],
# 	"npc_necessario": "faccao21_gunner",
# },

# Fechando o array de missões


# Missão Extra 7: Negócio Duplo
# {
# 	"id": "extratro_7",
# 	"titulo": "Negócio Duplo",
# 	"descricao": "Realizar um negócio suspeito com informações conflitantes.",
# 	"recompensa": 220,
# 	"calor": 6.0,
# 	"requisitos": ["brisa:1", "dinheiro:150"],
# 	"npc_necessario": "faccao21_olheiro",
# }
# ] # fecha o array missoes_faccao21

