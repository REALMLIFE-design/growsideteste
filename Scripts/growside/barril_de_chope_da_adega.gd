class_name BarrilDeChopeDaAdega
extends RefCounted

## Fatia 2560: O barril de chope da adega, de madeira e cinta de lata, que conserva a espuma e a fama da casa.

const PRECO_barrchope := 6529
const GORJETA_barrchope := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_barrchope)
	comprada = true

static func gorjeta_barrchope() -> int:
	return GORJETA_barrchope if comprada else 0
