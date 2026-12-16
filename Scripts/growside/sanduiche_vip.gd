extends RefCounted
class_name SanduicheDoVip

## Fatia 627: o sanduiche que a casa
## mandava de brinde, comprado
## por R$739: cada visita rende +R$11
## do combo que chegava
## inteiro.

const PRECO_SANDUICHE := 739
const GORJETA_SANDUICHE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SANDUICHE):
		return false
	comprada = true
	return true

static func gorjeta_sanduiche() -> int:
	if comprada:
		return GORJETA_SANDUICHE
	return 0
