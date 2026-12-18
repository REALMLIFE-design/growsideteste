class_name MelacoDaAdega
extends RefCounted

## Fatia 2325: melaco adoçava a rapadura e cada visita rendia prata

const PRECO_MELACO := 5824
const GORJETA_MELACO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MELACO)
	comprada = true

static func gorjeta_melaco() -> int:
	return GORJETA_MELACO if comprada else 0
