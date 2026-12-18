class_name TesouraDeFitaDoPonto
extends RefCounted

## Fatia 2117: a tesoura de fita do ponto cortou o laço do pedido com o fio cego de sempre e a visita que pediu o corte da tesoura de fita do ponto e cada visita rendia prata

const PRECO_TESFIT := 5200
const GORJETA_TESFIT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESFIT)
	comprada = true

static func gorjeta_tesfit() -> int:
	return GORJETA_TESFIT if comprada else 0
