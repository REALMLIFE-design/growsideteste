extends RefCounted
class_name BigodeDoChefao

## Fatia 760: cada visita rende +R$11
## o bigode aparado que impunha respeito antes de qualquer aperto de mao

const PRECO_BIGODE := 1138
const GORJETA_BIGODE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BIGODE):
		return false
	comprada = true
	return true

static func gorjeta_bigode() -> int:
	if comprada:
		return GORJETA_BIGODE
	return 0
