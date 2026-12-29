extends Node
## Restaurant System - Sistema de restaurantes no jogo.
##
## O jogador pode comer em restaurantes para recuperar saúde e ganhar buffs temporários.

@export var restaurantes_disponiveis := [
    "american_diner",
    "italian_pizzeria", 
    "japanese_sushi",
    "steak_house"
]

var _player: Node3D
var _current_restaurant: String = ""

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("RestaurantSystem: Player não encontrado")

func comer_no_restaurante(tipo: String) -> Dictionary:
	if not _valido_tipo(tipo):
		return {"sucesso": false, "motivo": "Tipo de restaurante inválido"}
	
	# Verificar se jogador tem dinheiro
	if not _player.has_method("get_dinheiro"):
		return {"sucesso": false, "motivo": "Sistema de dinheiro nao disponivel"}
	
	var dinheiro = _player.get_dinheiro()
	# Custos variam por tipo
	var custos := {
		"american_diner": 50,
		"italian_pizzeria": 75,
		"japanese_sushi": 100,
		"steak_house": 150
	}
	
	if dinheiro < custos[tipo]:
		return {"sucesso": false, "motivo": "Dinheiro insuficiente! Precisa de $" + str(custos[tipo])}
	
	# Descontar dinheiro
	_player.add_money(-custos[tipo])
	
# Recuperar saúde e ganhar buff
	var resultados := {
		"american_diner": {"health": 30, "buff": "respeito +10", "duration": 300},
		"italian_pizzeria": {"health": 40, "buff": "velocidade +10%", "duration": 300},
		"japanese_sushi": {"health": 50, "buff": "sorte +15%", "duration": 300},
		"steak_house": {"health": 60, "buff": "forca +20%", "duration": 300}
	}
	
	var resultado := resultados[tipo]
	if _player.has_method("add_health"):
		# Assuming max health is 100, add up to max
		var current_health = _player.health if _player.has_method("get_health") else 50
		var nova_health = min(100, current_health + resultados[tipo].health)
		_player.set_health(nova_health) if _player.has_method("set_health") else ""
	
	push_warning("Restaurant: Comido no " + tipo + " - +$resultado.health de saúde, buff: $resultado.buff por $resultado.duration segundos")
	
	return {"sucesso": true, "health_ganha": resultado.health, "buff": resultado.buff, "duracao": resultado.duration}

func _valido_tipo(tipo: String) -> bool:
	return restaurantes_disponiveis.has(tipo)