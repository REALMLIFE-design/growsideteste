extends RefCounted
class_name CasacoDoDespachante

## Fatia 486: o casaco de paletó que o despachante pendura
## na cadeira da apólice, comprado por R$322: cada indenização
## paga com o casaco na cadeira rende +R$11 da papelada terno.

const PRECO_CASACO := 322
const CAIXINHA_CASACO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CASACO):
		return false
	comprado = true
	return true

static func caixinha_casaco() -> int:
	if comprado:
		return CAIXINHA_CASACO
	return 0
