class_name BaldeDoGeloDoBar
extends RefCounted

## Fatia 2855: o balde de gelo do bar chegava da fabrica de gelo da estacao de manha e a visita que pescava o gelo no balde gelava o copo da dose e cada visita rendia prata

const PRECO_BALDEGELO := 7414
const GORJETA_BALDEGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDEGELO)
	comprada = true

static func gorjeta_baldegelo() -> int:
	return GORJETA_BALDEGELO if comprada else 0
