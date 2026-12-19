class_name PortaTrelicaDoPonto
extends RefCounted

## Fatia 2067: a porta trelica do ponto marcou a chegada do fregues com o ranger manso de sempre e a visita que empurrou a porta trelica do ponto e cada visita rendia prata

const PRECO_TRELICAPONTO := 5050
const GORJETA_TRELICAPONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRELICAPONTO)
	comprada = true

static func gorjeta_trelicaponto() -> int:
	return GORJETA_TRELICAPONTO if comprada else 0
