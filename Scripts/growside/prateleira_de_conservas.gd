extends RefCounted
class_name PrateleiraDeConservas

## Fatia 325: a prateleira de conservas da vó que o Nino encosta na
## isopor da adega, comprada no celular por R$260: cada gelada vendida
## rende a pinguinha de conservas que o fregues leva junto.

const PRECO_PRATELEIRA := 260
const PINGUINHA_POR_GELADA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRATELEIRA):
		return false
	comprada = true
	return true

static func pinguinha_conserva() -> int:
	if comprada:
		return PINGUINHA_POR_GELADA
	return 0
