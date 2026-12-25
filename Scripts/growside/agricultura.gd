extends Node
## Agricultura - Sistema completo de plantio, cultivo e colheita.
##
## Gerencia:
## - Plantas no mundo (instanciadas como Node3D)
## - Água nos regadores/balde
## - Fertilização
## - Colheita e recompensa
## - Vendedor de sementes

# Tipos de planta
const TIPOS_PLANTA := ["maconha"]

# Estado da planta
enum EstadoPlanta {
	PLANTADA,
	CRESCENDO,
	PRONTA_PARA_COLHER,
	COLHIDA
}

# Dados da planta
@export var tempo_crescimento: float = 60.0  # 60 segundos para crescer
@export var brisa_necessaria: float = 3.0   # brisa necessária para crescer
@export var respect_ganho: int = 1          # respect ao colher

# Instâncias de plantas no mundo
var plantas_mundo: Dictionary = {}  # planta_id -> {tipo, estado, posicao, idade, agua, brisa}

# Regador/balde do player
var player_regador: Node3D = null
var player_regador_tipo: String = ""  # "regador" ou "balde"
var player_agua_carrying: int = 0     # quantidade de água carregada
var player_capacidade_agua: int = 50   # capacidade máxima

# Vendedor de sementes
var vendedor_sementes_npc: Node3D = null

func push_debug(msg: String) -> void:
	print(msg)

func _ready() -> void:
	# Inicializar sistema
	push_debug("Agricultura: Sistema inicializado")
	_registrar_vendedor_sementes()

func _registrar_vendedor_sementes() -> void:
	# O vendedor de sementes será criado quando o jogador comprar
	# ou pode ser spawnado naturalmente no mercado
	push_debug("Agricultura: Vendedor de sementes registado (será instanciado na loja)")

## Player pega o regador/balde
func pegar_regador(tipo: String, nodo: Node3D) -> void:
	player_regador = nodo
	player_regador_tipo = tipo
	
	if tipo == "regador":
		player_capacidade_agua = 50
	elif tipo == "balde":
		player_capacidade_agua = 100
	
	player_agua_carrying = player_capacidade_agua
	push_debug("Agricultura: " + tipo + " adquirido com " + str(player_capacidade_agua) + " de água")

## Player usa o regador em uma planta
func usar_regador_em_planta(planta_id: String) -> bool:
	if not plantas_mundo.has(planta_id):
		return false
	
	var planta: Dictionary = plantas_mundo[planta_id]
	
	if planta["estado"] != EstadoPlanta.PLANTADA and planta["estado"] != EstadoPlanta.CRESCENDO:
		push_debug("Agricultura: planta nao pode ser regada no estado atual")
		return false
	
	if player_regador == null:
		return false
	
	if player_regador_tipo == "regador" and player_agua_carrying > 0:
		# Regar planta
		var novo_agua: int = int(planta["agua"]) + 10
		if novo_agua > 100:
			novo_agua = 100
		plantas_mundo[planta_id]["agua"] = novo_agua
		player_agua_carrying -= 10
		push_debug("Agricultura: planta regada, agora tem " + str(novo_agua) + "% de água")
		return true
	
	elif player_regador_tipo == "balde" and player_agua_carrying > 0:
		var novo_agua: int = int(planta["agua"]) + 20
		if novo_agua > 100:
			novo_agua = 100
		plantas_mundo[planta_id]["agua"] = novo_agua
		player_agua_carrying -= 20
		push_debug("Agricultura: planta regada com balde, agora tem " + str(novo_agua) + "% de água")
		return true
	
	return false

## Player planta uma semente
func plantar_semente(tipo_semente: String, posicao: Vector3) -> String:
	var planta_id := "planta_" + str(Time.get_ticks_msec())
	
	plantas_mundo[planta_id] = {
		"tipo": tipo_semente,
		"estado": EstadoPlanta.PLANTADA,
		"posicao": posicao,
		"idade": 0.0,
		"agua": 50.0,  # começa com 50% de água
		"brisa": 0.0
	}
	
	# Instanciar modelo da planta no mundo
	var cena_path := ""
	match tipo_semente:
		"maconha":
			cena_path = "res://scenes/agricultura/planta_maconha.tscn"
	
	if cena_path == "":
		push_error("Agricultura: tipo de semente nao reconhecido: " + tipo_semente)
		return planta_id
	
	var cena := load(cena_path)
	if cena == null:
		push_error("Agricultura: nao carregou cena da planta")
		return planta_id
	
	var inst: Node = cena.instantiate()
	if inst is Node3D:
		(inst as Node3D).global_position = posicao
		inst.name = "Planta_" + tipo_semente
		get_tree().current_scene.add_child(inst)
		push_debug("Agricultura: planta " + tipo_semente + " instanciada em " + str(posicao))
	
	# Iniciar timer de crescimento automaticamente via process
	# (em um sistema real usariamos um timer global)
	
	return planta_id

## Atualizar estado da planta (chamar todo frame ou via timer)
func atualizar_plantas(delta: float) -> void:
	var ids := plantas_mundo.keys()
	
	for planta_id in ids:
		if not plantas_mundo.has(planta_id):
			continue
		
		var planta: Dictionary = plantas_mundo[planta_id]
		planta["idade"] += delta
		
		# Progresso baseado em água e tempo
		var progresso: float = delta * (1.0 + float(planta["agua"]) / 100.0)
		planta["idade"] += progresso
		
		if planta["idade"] >= tempo_crescimento and planta["agua"] > 20:
			plantas_mundo[planta_id]["estado"] = EstadoPlanta.PRONTA_PARA_COLHER
			push_debug("Agricultura: planta " + str(planta["tipo"]) + " pronta para colher!")
	
	# Atualizar posição visual da planta no mundo
	# (isso seria conectado aos nós de cena reais)

## Colher planta
func colher_planta(planta_id: String) -> Dictionary:
	if not plantas_mundo.has(planta_id):
		return {}
	
	var planta: Dictionary = plantas_mundo[planta_id]
	
	if planta["estado"] != EstadoPlanta.PRONTA_PARA_COLHER:
		return {}
	
	# Remover planta do mundo
	var tipo: String = str(planta["tipo"])
	
	# Recompensa: brisa e respect
	var recompensa_brisa := int(brisa_necessaria)
	var recompensa_respect := respect_ganho
	
	# Limpar planta
	plantas_mundo.erase(planta_id)
	
	push_debug("Agricultura: planta " + tipo + " colhida - +" + str(recompensa_brisa) + " brisa +" + str(recompensa_respect) + " respect")
	
	return {
		"brisa": recompensa_brisa,
		"respect": recompensa_respect,
		"tipo": tipo
	}

## Comprar semente
func comprar_semente(tipo_semente: String, dinheiro: int) -> Dictionary:
	var precos := {
		"maconha": 50
	}
	
	var preco: int = int(precos.get(tipo_semente, 50))
	
	if dinheiro < preco:
		return {"sucesso": false, "motivo": "dinheiro insuficiente"}
	
	return {
		"sucesso": true,
		"novo_dinheiro": dinheiro - preco,
		"semente": tipo_semente
	}

## Verificar se jogador pode colher
func pode_colher(planta_id: String) -> bool:
	if not plantas_mundo.has(planta_id):
		return false
	
	var planta: Dictionary = plantas_mundo[planta_id]
	return planta["estado"] == EstadoPlanta.PRONTA_PARA_COLHER

## Adicionar água ao jogador (depois de encher em fonte)
func encher_agua(quantia: int) -> int:
	player_agua_carrying += quantia
	if player_agua_carrying > player_capacidade_agua:
		player_agua_carrying = player_capacidade_agua
	return player_agua_carrying
