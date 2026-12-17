extends RefCounted
class_name MoedaDaSorte

## Fatia 587: a moeda de brinquedo que
## brilha na mesinha, comprada por R$619:
## cada rodada rende +R$11 do azar que
## viu a moeda e foi embora.

const PRECO_MOEDA := 619
const GORJETA_MOEDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOEDA):
		return false
	comprada = true
	return true

static func gorjeta_moeda() -> int:
	if comprada:
		return GORJETA_MOEDA
	return 0
