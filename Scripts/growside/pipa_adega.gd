extends RefCounted
class_name PipaDaAdega

## Fatia 739: cada visita rende +R$11
## a pipa de vinho que guardava o melhor da safra

const PRECO_PIPA := 1075
const GORJETA_PIPA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PIPA):
		return false
	comprada = true
	return true

static func gorjeta_pipa() -> int:
	if comprada:
		return GORJETA_PIPA
	return 0
