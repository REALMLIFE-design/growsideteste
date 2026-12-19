class_name BarrilDeChopeDoBar
extends RefCounted

## Fatia 3635: Barril de Chope do Bar, O barril de chope do bar manteve a espuma perfeita ate o ultimo copo..

const PRECO_BARRIL := 9298
const GORJETA_BARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRIL)
	comprada = true

static func gorjeta_barril() -> int:
	return GORJETA_BARRIL if comprada else 0
