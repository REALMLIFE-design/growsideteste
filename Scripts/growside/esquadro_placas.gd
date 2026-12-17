extends RefCounted
class_name EsquadroDaPlaca

## Fatia 727: cada placa rende +R$11
## o esquadro que deixava a letra de joelhos de tão reta

const PRECO_ESQUADRO := 1039
const GORJETA_ESQUADRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESQUADRO):
		return false
	comprada = true
	return true

static func gorjeta_esquadro() -> int:
	if comprada:
		return GORJETA_ESQUADRO
	return 0
