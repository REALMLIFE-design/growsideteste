class_name PaninhoDoBaldeDoAdego
extends RefCounted

## Fatia 2955: o paninho do balde do adego dobrado na borda servia de apoio da cuia da agua e a visita que se enxugou no paninho do balde se sentiu da familia do balcão e cada visita rendia prata

const PRECO_PANINHOBALDE := 7714
const GORJETA_PANINHOBALDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOBALDE)
	comprada = true

static func gorjeta_paninhobalde() -> int:
	return GORJETA_PANINHOBALDE if comprada else 0
