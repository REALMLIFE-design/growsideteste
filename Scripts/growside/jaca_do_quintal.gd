extends RefCounted
class_name JacaDoQuintal

## Fatia 854: cada visita rende +R$11
## a jaca do quintal que caiu na laje do vizinho e virou sobremesa da rua inteira

const PRECO_JACA := 1420
const GORJETA_JACA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JACA):
		return false
	comprada = true
	return true

static func gorjeta_jaca() -> int:
	if comprada:
		return GORJETA_JACA
	return 0
