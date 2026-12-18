class_name CopoLongoDoBar
extends RefCounted

## Fatia 1723: o copo longo do bar servia o refresco da tarde com duas rodadas de gelo e o fregues que pedia o copo longo do bar ficava até o sol se pôr e cada visita rendia prata

const PRECO_copolongo := 4018
const GORJETA_copolongo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copolongo)
	comprada = true

static func gorjeta_copolongo() -> int:
	return GORJETA_copolongo if comprada else 0
