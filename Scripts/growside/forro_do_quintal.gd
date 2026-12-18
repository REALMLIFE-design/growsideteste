class_name ForroDoQuintal
extends RefCounted

## Fatia 2336: forro novo tapava o buraco e cada visita rendia prata

const PRECO_FORRO := 5857
const GORJETA_FORRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORRO)
	comprada = true

static func gorjeta_forro() -> int:
	return GORJETA_FORRO if comprada else 0
