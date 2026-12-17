extends RefCounted
class_name FigaDaSorte

## Fatia 730: cada aposta rende +R$11
## a figa que fechava o corpo contra o azar do dado

const PRECO_FIGA := 1048
const GORJETA_FIGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FIGA):
		return false
	comprada = true
	return true

static func gorjeta_figa() -> int:
	if comprada:
		return GORJETA_FIGA
	return 0
