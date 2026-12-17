extends RefCounted
class_name FrigideiraDoSeguro

## Fatia 625: a frigideira que fritura
## sem espirrar, comprada
## por R$733: cada visita rende +R$11
## do ovo que sempre
## vira.

const PRECO_FRIGIDEIRA := 733
const GORJETA_FRIGIDEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FRIGIDEIRA):
		return false
	comprada = true
	return true

static func gorjeta_frigideira() -> int:
	if comprada:
		return GORJETA_FRIGIDEIRA
	return 0
