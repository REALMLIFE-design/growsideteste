class_name PolentaDaAdega
extends RefCounted

## Fatia 1840: a polenta da adega fritava na frigideira do fim de semana e o fregues que provava a polenta da adega pedia a dose do sul pra acompanhar e cada visita rendia prata

const PRECO_polenta := 4369
const GORJETA_polenta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_polenta)
	comprada = true

static func gorjeta_polenta() -> int:
	return GORJETA_polenta if comprada else 0
