extends RefCounted
class_name GrafiteDoBoletim

## Fatia 595: o pote de grafite 2B que nunca acaba,
## comprado por R$643: cada conferencia
## rende +R$11 da risada que sai no rascunho.

const PRECO_GRAFITE := 643
const GORJETA_GRAFITE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GRAFITE):
		return false
	comprada = true
	return true

static func gorjeta_grafite() -> int:
	if comprada:
		return GORJETA_GRAFITE
	return 0
