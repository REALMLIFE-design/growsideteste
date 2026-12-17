extends RefCounted
class_name AlmofadaDaSala

## Fatia 559: a almofada bordada que deixa o sofá
## da sala macio pra visita assentar, comprada por
## R$535: cada visita da sala rende +R$11 da
## caixinha do sofá convidativo.

const PRECO_ALMOFADA := 535
const GORJETA_ALMOFADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALMOFADA):
		return false
	comprada = true
	return true

static func gorjeta_almofada() -> int:
	if comprada:
		return GORJETA_ALMOFADA
	return 0
