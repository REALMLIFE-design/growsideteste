class_name CubaDaAdega
extends RefCounted

## Fatia 1685: a cuba da adega lavava o copo da dose no canto do balcão e o fregues que via a cuba da adega brilhar pedia o copo da casa e cada visita rendia prata

const PRECO_cuba := 3904
const GORJETA_cuba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cuba)
	comprada = true

static func gorjeta_cuba() -> int:
	return GORJETA_cuba if comprada else 0
