class_name ChinelinhoDoBar
extends RefCounted

## Fatia 1728: o chinelinho do bar esperava o fregues da casa na porta da cozinha e quem calçava o chinelinho do bar tinha cadeira cativa no balcão e cada visita rendia prata

const PRECO_chinelinho := 4033
const GORJETA_chinelinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chinelinho)
	comprada = true

static func gorjeta_chinelinho() -> int:
	return GORJETA_chinelinho if comprada else 0
