class_name TorneiraDeBarrilDaAdega
extends RefCounted

## Fatia 1380: a torneira de barril no balcão da adega servia o vinho da casa na canequinha e o fregues que puxava a torneira ouvia o avô contar da primeira safra e cada visita rendia prata

const PRECO_TORNEIRA := 2989
const GORJETA_TORNEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRA)
	comprada = true

static func gorjeta_torneira() -> int:
	return GORJETA_TORNEIRA if comprada else 0
