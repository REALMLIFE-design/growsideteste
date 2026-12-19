class_name CachoDoQuintal
extends RefCounted

## Fatia 1686: o cacho do quintal pendia da parreira sobre o banco da varanda e a visita que arrancava o cacho do quintal levava a uva da tarde e cada visita rendia prata

const PRECO_cacho := 3907
const GORJETA_cacho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cacho)
	comprada = true

static func gorjeta_cacho() -> int:
	return GORJETA_cacho if comprada else 0
