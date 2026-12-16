extends RefCounted
class_name DegustadorDaAdega

## Fatia 583: o copinho de degustacao que
## apresenta o vinho da adega, comprado por
## R$607: cada visita rende +R$11 da estimacao
## do apreciador que provou a dose servida.

const PRECO_DEGUSTADOR := 607
const GORJETA_DEGUSTADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DEGUSTADOR):
		return false
	comprada = true
	return true

static func gorjeta_degustador() -> int:
	if comprada:
		return GORJETA_DEGUSTADOR
	return 0
