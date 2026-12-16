extends RefCounted
class_name AromaDoTaxi

## Fatia 398: o aromatizador de pinho que o taxista pendura no
## retrovisor, comprado no celular por R$230: táxi cheirando bem
## rende a gorjeta do aroma a cada corrida.

const PRECO_AROMA := 230
const GORJETA_AROMA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AROMA):
		return false
	comprada = true
	return true

static func gorjeta_aroma() -> int:
	if comprada:
		return GORJETA_AROMA
	return 0
