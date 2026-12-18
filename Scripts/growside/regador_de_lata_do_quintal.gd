class_name RegadorDeLataDoQuintal
extends RefCounted

## Fatia 2776: o regador de lata do quintal furava o bico de prego e a visita que regava a horta de tarde levava o maço da salsa nova e cada visita rendia prata

const PRECO_REGADOR := 7177
const GORJETA_REGADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGADOR)
	comprada = true

static func gorjeta_regador() -> int:
	return GORJETA_REGADOR if comprada else 0
