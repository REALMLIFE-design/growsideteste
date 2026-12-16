extends RefCounted
class_name GavetaDaRifa

## Fatia 561: a gaveta de aço que guarda os
## bilhetes vendidos da rifa sem perder nenhum,
## comprada por R$541: cada rifa sorteada rende
## +R$11 da comissão dos bilhetes arquivados.

const PRECO_GAVETA := 541
const GORJETA_GAVETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func gorjeta_gaveta() -> int:
	if comprada:
		return GORJETA_GAVETA
	return 0
