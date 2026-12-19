class_name CafeCoadoDoBar
extends RefCounted

## Fatia 1878: o café coado do bar pingava devagar no coador de pano do balcão e o fregues que esperava o café coado do bar já pedia o pão na chapa junto e cada visita rendia prata

const PRECO_cafecoado := 4483
const GORJETA_cafecoado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cafecoado)
	comprada = true

static func gorjeta_cafecoado() -> int:
	return GORJETA_cafecoado if comprada else 0
