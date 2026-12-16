extends RefCounted
class_name FraqueDoChefao

## Fatia 604: o fraque de gala que o chefao
## reserva pro jantar dos chefes, comprado
## por R$670: cada visita rende +R$11
## da reverencia que abre a
## mesa dos pesados.

const PRECO_FRAQUE := 670
const GORJETA_FRAQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FRAQUE):
		return false
	comprada = true
	return true

static func gorjeta_fraque() -> int:
	if comprada:
		return GORJETA_FRAQUE
	return 0
