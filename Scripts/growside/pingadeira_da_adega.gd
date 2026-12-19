class_name PingadeiraDaAdega
extends RefCounted

## Fatia 1750: a pingadeira da adega enchia o copo do fregues gota a gota no balcão e o fregues que esperava a pingadeira da adega elogiava a dose caprichada e cada visita rendia prata

const PRECO_pingadeira := 4099
const GORJETA_pingadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pingadeira)
	comprada = true

static func gorjeta_pingadeira() -> int:
	return GORJETA_pingadeira if comprada else 0
