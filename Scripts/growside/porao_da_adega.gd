class_name PoraoDaAdega
extends RefCounted

## Fatia 1760: o porão da adega guardava a reserva da casa na escada de baixo e o fregues que descia ao porão da adega saía com a garrafa rara e cada visita rendia prata

const PRECO_porao := 4129
const GORJETA_porao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_porao)
	comprada = true

static func gorjeta_porao() -> int:
	return GORJETA_porao if comprada else 0
