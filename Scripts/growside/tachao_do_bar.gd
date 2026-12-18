class_name TachoDoBar
extends RefCounted

## Fatia 1488: o tacho de cobre no fogão do bar fritava o torresmo da rodada e a visita que ouvia o torresmo chiando no tacho pedia a gelada logo pra acompanhar e cada visita rendia prata

const PRECO_tacho := 3313
const GORJETA_tacho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tacho)
	comprada = true

static func gorjeta_tacho() -> int:
	return GORJETA_tacho if comprada else 0
