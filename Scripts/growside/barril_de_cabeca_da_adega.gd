class_name BarrilDeCabecaDaAdega
extends RefCounted

## Fatia 2255: barril de cabeca que rendia a primeira dose e cada visita rendia prata

const PRECO_BARRILCAB := 5614
const GORJETA_BARRILCAB := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRILCAB)
	comprada = true

static func gorjeta_barrilcab() -> int:
	return GORJETA_BARRILCAB if comprada else 0
