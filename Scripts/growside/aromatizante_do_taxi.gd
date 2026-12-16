extends RefCounted
class_name AromatizanteDoTaxi

## Fatia 492: o pinheirinho de cheirinho bom pendurado no
## espelho do táxi, comprado por R$334: cada corrida com o
## carro cheiroso rende +R$10 da gratidão do passageiro
## que respira fundo e relaxa.

const PRECO_AROMA := 334
const GORJETA_AROMA := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_AROMA):
		return false
	comprado = true
	return true

static func gorjeta_aroma() -> int:
	if comprado:
		return GORJETA_AROMA
	return 0
