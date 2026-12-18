class_name FarofaDaAdega
extends RefCounted

## Fatia 1795: a farofa da adega vinha na cuscuzeira junto da dose e o fregues que pinicava a farofa da adega alongava a rodada no balcão e cada visita rendia prata

const PRECO_farofa := 4234
const GORJETA_farofa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_farofa)
	comprada = true

static func gorjeta_farofa() -> int:
	return GORJETA_farofa if comprada else 0
