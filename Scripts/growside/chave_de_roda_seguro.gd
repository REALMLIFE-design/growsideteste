extends RefCounted
class_name ChaveDeRodaDoSeguro

## Fatia 768: cada visita rende +R$11
## a chave de roda que dormia no porta-malas e virou seguro contra o assalto

const PRECO_CHAVEDERODA := 1162
const GORJETA_CHAVEDERODA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVEDERODA):
		return false
	comprada = true
	return true

static func gorjeta_chavederoda() -> int:
	if comprada:
		return GORJETA_CHAVEDERODA
	return 0
