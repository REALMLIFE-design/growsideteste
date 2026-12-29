extends Node
## Postos de Gasolina - Sistema de postos de gasolina no jogo.
##
## O jogador pode abastecer veículos para recuperar capacidade de combustível.

@export var preco_combustivel: float = 35.0   # Preço por unidade de combustível
@export var capacidade_maxima: float = 100.0  # Capacidade total do tanque

var _player: Node3D
var _posto_instance: Node3D = null

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("PostosGasolina: Player não encontrado")

func abastecer(quantia: float) -> Dictionary:
	if not _player.has_method("get_dinheiro"):
		return {"sucesso": false, "motivo": "Sistema de dinheiro nao disponivel"}
	
	var custo = quantia * preco_combustivel
	var dinheiro_atual = _player.get_dinheiro()
	
	if dinheiro_atual < custo:
		return {"sucesso": false, "motivo": "Dinheiro insuficiente! Precisa de $" + str(custo)}
	
	# Descontar dinheiro
	_player.add_money(-custo)
	
	# Adicionar combustível ao jogador (simulado)
	var nova_capacidade = min(capacidade_maxima, 0 + quantia) # Simplificado
	
	push_warning("Posto: Abastecido $" + str(quantia) + " unidades - Custo: $" + str(custo))
	
	return {"sucesso": true, "custo": custo, "nova_capacidade": nova_capacidade}

func verificar_nivel_gasolina() -> float:
	# Retornar nível atual (simulado)
	return 50.0  # Valor padrão