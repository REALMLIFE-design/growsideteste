class_name CovaDaRabaneteNovaDoQuintal
extends RefCounted

## Fatia 3051: a cova da rabanete nova do quintal pintou a terra de rosa antes da colheita da semana e a visita que arrancou o rabanete novo da cova levou a travessa picada inteira e cada visita rendia prata

const PRECO_COVARABANETENOVA := 8002
const GORJETA_COVARABANETENOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARABANETENOVA)
	comprada = true

static func gorjeta_covarabanetenova() -> int:
	return GORJETA_COVARABANETENOVA if comprada else 0
