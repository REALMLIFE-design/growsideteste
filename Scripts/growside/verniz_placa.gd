extends RefCounted
class_name VernizDaPlaca

## Fatia 610: o verniz brilhante que protege
## a placa do sol e da chuva, comprado
## por R$688: cada visita rende +R$11
## do brilho que faz o
## nome durar.

const PRECO_VERNIZ := 688
const GORJETA_VERNIZ := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VERNIZ):
		return false
	comprada = true
	return true

static func gorjeta_verniz() -> int:
	if comprada:
		return GORJETA_VERNIZ
	return 0
