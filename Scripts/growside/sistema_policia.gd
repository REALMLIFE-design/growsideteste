extends Node
## Sistema de Polícia e Wanted Level.
##
## O jogador ganha calor ao cometer crimes.
## Quando o calor chega ao limite, a polícia é acionada.
## O jogador pode pagar propina ou fugir.

@export var calor_para_wanted: int = 100   # Limite de calor para wanted level 1
@export var wanted_decay_per_minute: float = 5.0  # Calor que decai por minuto sem crimes

var _player: Node3D
var _wanted_level: int = 0
var _calor_atual: int = 0
var _wanted_timer: float = 0.0

func push_debug(msg: String) -> void:
	print(msg)

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("SistemaPolícia: Player não encontrado")
		return
	_calor_atual = 0
	_wanted_level = 0

## Adicionar calor (quando jogador comete crimes)
func adicionar_calor(quantia: int) -> void:
	_calor_atual += quantia
	push_debug("SistemaPolícia: +" + str(quantia) + " calor. Total: " + str(_calor_atual))
	
	_verificar_wanted()

## Verificar se wanted level deve aumentar
func _verificar_wanted() -> void:
	if _calor_atual >= calor_para_wanted:
		_wanted_level += 1
		_calor_atual -= calor_para_wanted
		_wanted_timer = 0.0
		_wanted_alterado(_wanted_level)
		push_debug("SistemaPolícia: Wanted Level " + str(_wanted_level) + "!")
	
## Decair calor com o tempo
func _process(delta: float) -> void:
	if _wanted_level > 0:
		_wanted_timer += delta
		if _wanted_timer >= 60.0:  # 1 minuto
			_wanted_timer = 0.0
			_calor_atual = maxf(0, _calor_atual - wanted_decay_per_minute)
			if _calor_atual <= 0:
				_wanted_level -= 1
				if _wanted_level < 0:
					_wanted_level = 0
				_wanted_alterado(_wanted_level)
				push_debug("SistemaPolícia: Wanted Level reduzido para " + str(_wanted_level))
	
func _wanted_alterado(level: int) -> void:
	push_debug("SistemaPolícia: Nível de procurado = " + str(level))
	# Aqui seriam acionados eventos:
	# - Mais policiais na rua
	# - Checkpoints
	# - Multiplicador de calor aumentado, etc.

## Pagar propina para reduzir wanted level
func pagar_propina(quantia: int) -> Dictionary:
	if not _player.has_method("get_dinheiro"):
		return {"sucesso": false, "motivo": "Sistema de dinheiro nao disponivel"}
	
	var dinheiro: int = int(_player.get_dinheiro())
	var custo_propina := quantia * 10  # custo da propina
	
	if dinheiro < custo_propina:
		return {"sucesso": false, "motivo": "Dinheiro insuficiente para propina"}
	
	# Descontar dinheiro
	_player.add_money(-custo_propina)
	
	# Reduzir calor
	var reducao: int = int(min(float(calor_para_wanted), float(_calor_atual) - (float(calor_para_wanted) * 0.5)))
	_calor_atual -= reducao
	
	if _calor_atual <= 0 and _wanted_level > 0:
		_wanted_level -= 1
	
	_wanted_alterado(_wanted_level)
	
	return {"sucesso": true, "novo_calor": _calor_atual, "nivel_wanted": _wanted_level}

## Verificar nível wanted atual
func get_wanted_level() -> int:
	return _wanted_level

func get_calor_atual() -> int:
	return _calor_atual
