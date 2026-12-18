class_name TiraGostoDoBar
extends RefCounted

## Fatia 1833: o tira-gosto do bar mudava com a feira da quinta no balcão e o fregues que provava o tira-gosto do bar pedia a rodada da casa pra acompanhar e cada visita rendia prata

const PRECO_tiragosto := 4348
const GORJETA_tiragosto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tiragosto)
	comprada = true

static func gorjeta_tiragosto() -> int:
	return GORJETA_tiragosto if comprada else 0
