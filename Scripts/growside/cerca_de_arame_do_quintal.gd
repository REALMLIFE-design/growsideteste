class_name CercaDeArameDoQuintal
extends RefCounted

## Fatia 1346: a cerca de arame farpado em volta do quintal segurava o bode da casa e a visita que olhava o bode de longe ria antes mesmo de bater na porta e cada visita rendia prata

const PRECO_ARAME := 2887
const GORJETA_ARAME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARAME)
	comprada = true

static func gorjeta_arame() -> int:
	return GORJETA_ARAME if comprada else 0
