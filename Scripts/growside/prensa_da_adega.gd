class_name PrensaDaAdega
extends RefCounted

## Fatia 2720: a prensa da adega espremia a uva da safra e a visita que acompanhava a moagem provava o mosto do dia e cada visita rendia prata

const PRECO_PRENSA := 7009
const GORJETA_PRENSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRENSA)
	comprada = true

static func gorjeta_prensa() -> int:
	return GORJETA_PRENSA if comprada else 0
