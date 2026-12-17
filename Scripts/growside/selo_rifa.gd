extends RefCounted
class_name SeloDaRifa

## Fatia 577: o selo dourado que autentica
## os bilhetes da rifa, comprado por
## R$589: cada visita rende +R$11 da confianca
## do apostador que viu o selo no bilhete.

const PRECO_SELO := 589
const GORJETA_SELO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SELO):
		return false
	comprada = true
	return true

static func gorjeta_selo() -> int:
	if comprada:
		return GORJETA_SELO
	return 0
