class_name PilaoDoBar
extends RefCounted

## Fatia 1983: o pilao do bar socava o alho do tempero com a batida forte e o fregues que ouviu o pilao do bar sabia que o tempero era feito na hora e cada visita rendia prata

const PRECO_PILAO := 4798
const GORJETA_PILAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PILAO)
	comprada = true

static func gorjeta_pilao() -> int:
	return GORJETA_PILAO if comprada else 0
