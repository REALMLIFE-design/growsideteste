class_name DedoDuroDoBar
extends RefCounted

## Fatia 1688: o dedo-duro do bar apontava a fofoca da rua do balcão e o fregues que comprava o dedo-duro do bar sabia a novidade antes de todos e cada visita rendia prata

const PRECO_dedoduro := 3913
const GORJETA_dedoduro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dedoduro)
	comprada = true

static func gorjeta_dedoduro() -> int:
	return GORJETA_dedoduro if comprada else 0
