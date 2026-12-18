class_name ColherDePauDoBar
extends RefCounted

## Fatia 1933: a colher de pau do bar mexia o feijão da marmita no fogão do fundo e o fregues que provava da colher de pau do bar aprovava o tempero da casa sem farejar e cada visita rendia prata

const PRECO_colherpau := 4648
const GORJETA_colherpau := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_colherpau)
	comprada = true

static func gorjeta_colherpau() -> int:
	return GORJETA_colherpau if comprada else 0
