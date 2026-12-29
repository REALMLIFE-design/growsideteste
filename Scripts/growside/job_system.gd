extends Node
## Job System - Sistema de trabalhos legais no jogo.
##
## O jogador pode trabalhar em diversos empregos legítimos para ganhar dinheiro,
## brisa e respeito. Exclui atividades criminosas.

@export var jobs_disponiveis := [
    "entregador",
    "motoboy", 
    "motorista",
    "garcom",
    "caixeiro_viajante",
    "zelador",
    "ronda_cidade",
    "faxineiro",
]

var _player: Node3D
var _trabalho_atual: String = ""
var _trabalho_feito_hoje: int = 0

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("JobSystem: Player não encontrado")

func iniciar_trabalho(trabalho: String) -> Dictionary:
	if not jobs_disponiveis.has(trabalho):
		return {"sucesso": false, "motivo": "Trabalho nao disponivel!"}
	
	# Verificar se ja tem trabalho
	if _trabalho_atual != "":
		return {"sucesso": false, "motivo": "Ja tem um trabalho em andamento!"}
	
	_trabalho_atual = trabalho
	_trabalho_feito_hoje = 0
	
	push_warning("JobSystem: Iniciando trabalho - " + trabalho)
	
	return {"sucesso": true, "trabalho": trabalho, "motivo": "Trabalho iniciado"}

func concluir_trabalho() -> Dictionary:
	if _trabalho_atual == "":
		return {"sucesso": false, "motivo": "Nao ha trabalho em andamento"}
	
	# Definir recomenda por tipo de trabalho
	var recompensas := {
		"entregador": {"dinheiro": 120, "brisa": 5, "respeito": 1},
		"motoboy": {"dinheiro": 90, "brisa": 3, "respeito": 1, "calor": 2},
		"motorista": {"dinheiro": 150, "brisa": 10, "respeito": 1},
		"garcom": {"dinheiro": 80, "brisa": 2, "respeito": 1},
		"caixeiro_viajante": {"dinheiro": 100, "brisa": 5, "respeito": 1},
		"zelador": {"dinheiro": 60, "brisa": 2, "respeito": 1},
		"ronda_cidade": {"dinheiro": 70, "brisa": 3, "respeito": 1, "calor": 1},
		"faxineiro": {"dinheiro": 50, "brisa": 2, "respeito": 1},
	}
	
	var recompensa = recompensas[_trabalho_atual]
	if not recompensa:
		return {"sucesso": false, "motivo": "Recompensa nao definida para este trabalho"}
	
	# Aplicar recompensas
	if _player.has_method("add_money"):
		_player.add_money(recompensa.dinheiro)
	if _player.has_method("add_brisa"):
		_player.add_brisa(recompensa.brisa)
	if _player.has_method("add_respeito"):
		_player.add_respeito(recompensa.respeito)
	
	# Calor pode ser negativo (reduzir calor) ou positivo (aumentar)
	if recompensa.has_key("calor") and _player.has_method("add_calor"):
		_player.add_calor(recompensa.calor)
	
	_trabalho_feito_hoje += 1
	_trabalho_atual = ""
	
	push_warning("JobSystem: Trabalho concluido - +" + str(recompensa.dinheiro) + "$, +" + str(recompensa.brisa) + " brisa, +" + str(recompensa.respeito) + " respeto")
	
	return {"sucesso": true, "dinheiro": recompensa.dinheiro, "brisa": recompensa.brisa, "respecto": recompensa.respeito, "calor": recompensa.calor}

func get_trabalhos_disponiveis() -> Array:
	return jobs_disponiveis.duplicate()

func trocar_trabalho(novo_trabalho: String) -> Dictionary:
	return iniciar_trabalho(novo_trabalho)