extends RefCounted
class_name BoletoDoSeguro

## Fatia 638: o boleto que chegava
## colorido todo mes, comprado
## por R$772: cada visita rende +R$11
## da apolice que nunca
## deixa a mae na mao.

const PRECO_BOLETO := 772
const GORJETA_BOLETO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLETO):
		return false
	comprada = true
	return true

static func gorjeta_boleto() -> int:
	if comprada:
		return GORJETA_BOLETO
	return 0
