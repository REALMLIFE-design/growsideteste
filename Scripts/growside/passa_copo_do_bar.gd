class_name PassaCopoDoBar
extends RefCounted

## Fatia 2138: o passa-copo do bar corria o balcão com o brinde de sempre e cada visita rendia prata

const PRECO_PASCOPO := 5263
const GORJETA_PASCOPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PASCOPO)
	comprada = true

static func gorjeta_pascopo() -> int:
	return GORJETA_PASCOPO if comprada else 0
