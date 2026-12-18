class_name CestoDeRoupaDoQuintal
extends RefCounted

## Fatia 2206: o cesto de roupa do quintal esperava o varal na manha de sempre e cada visita rendia prata

const PRECO_CESTOROU := 5467
const GORJETA_CESTOROU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOROU)
	comprada = true

static func gorjeta_cestorou() -> int:
	return GORJETA_CESTOROU if comprada else 0
