class_name BarrilDeAzeiteDaAdega
extends RefCounted

## Fatia 1985: o barril de azeite da adega vertia o ouro da colheita na lata da encomenda e o fregues que encheu no barril de azeite da adega levou o tempero da salada da semana e cada visita rendia prata

const PRECO_BARRILAZEITE := 4804
const GORJETA_BARRILAZEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRILAZEITE)
	comprada = true

static func gorjeta_barrilazeite() -> int:
	return GORJETA_BARRILAZEITE if comprada else 0
