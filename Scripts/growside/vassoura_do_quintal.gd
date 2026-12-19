class_name VassouraDoQuintal
extends RefCounted

## Fatia 1271: a vassoura de galho encostada no portão do quintal varria a calçada todo dia e a visita chegava com a entrada limpa e já entrava bem humorada e cada visita rendia prata

const PRECO_VASSOURA := 2662
const GORJETA_VASSOURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASSOURA)
	comprada = true

static func gorjeta_vassoura() -> int:
	return GORJETA_VASSOURA if comprada else 0
