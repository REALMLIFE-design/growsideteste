extends RefCounted
class_name EsponjaDoTanque

## Fatia 351: a esponja de raiz amarela do tanque da lavanderia,
## comprada no celular por R$240: espuma que solta na hora e cada
## lavagem de dinheiro rende o bônus da espuma extra.

const PRECO_ESPONJA := 240
const BONUS_POR_LAVAGEM := 13

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPONJA):
		return false
	comprada = true
	return true

static func espuma_extra() -> int:
	if comprada:
		return BONUS_POR_LAVAGEM
	return 0
