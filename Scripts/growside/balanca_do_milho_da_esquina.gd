class_name BalancaDoMilhoDaEsquina
extends RefCounted

## Fatia 2893: a balanca do milho da esquina pesava a saca do feirante no prato de ferro e a visita que comprava o milho pesado na balanca levava a espiga de brinde e cada visita rendia prata

const PRECO_BALANCAMILHO := 7528
const GORJETA_BALANCAMILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCAMILHO)
	comprada = true

static func gorjeta_balancamilho() -> int:
	return GORJETA_BALANCAMILHO if comprada else 0
