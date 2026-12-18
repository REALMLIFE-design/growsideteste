class_name EscorredorDeGeloDoBar
extends RefCounted

## Fatia 2128: o escorredor de gelo segurava o gelo do bar escorrendo a água fora do copo e cada visita rendia prata

const PRECO_ESCGELO := 5233
const GORJETA_ESCGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCGELO)
	comprada = true

static func gorjeta_escgelo() -> int:
	return GORJETA_ESCGELO if comprada else 0
