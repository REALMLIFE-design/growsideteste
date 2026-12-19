class_name PaoNaChapaDoBar
extends RefCounted

## Fatia 1913: o pão na chapa do bar estalava na manteiga da chapa quente do balcão e o fregues que pedia o pão na chapa do bar levava o café junto sem esperar e cada visita rendia prata

const PRECO_paonachapa := 4588
const GORJETA_paonachapa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_paonachapa)
	comprada = true

static func gorjeta_paonachapa() -> int:
	return GORJETA_paonachapa if comprada else 0
