class_name TacaDeChopeDoBar
extends RefCounted

## Fatia 3581: Taca de Chope do Bar, A taca de chope do bar tirava a espuma na medida exata da visita..

const PRECO_CHOPE := 9244
const GORJETA_CHOPE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHOPE)
	comprada = true

static func gorjeta_chope() -> int:
	return GORJETA_CHOPE if comprada else 0
