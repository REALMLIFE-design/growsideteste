extends RefCounted
class_name LençoDoEncontro

## Fatia 433: o lenço de seda que a vó guardou para os encontros com
## o Comendador, comprado no celular por R$245: cada contrato cumprido
## rende +R$9 de gorjeta do cheiro bom do aperto de mão final.

const PRECO_LENCO := 245
const GORJETA_LENCO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LENCO):
		return false
	comprada = true
	return true

static func gorjeta_lenco() -> int:
	if comprada:
		return GORJETA_LENCO
	return 0
