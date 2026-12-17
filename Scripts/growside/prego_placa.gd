extends RefCounted
class_name PregoDaPlaca

## Fatia 636: o prego que segurava
## tudo sem reklamar nunca, comprado
## por R$766: cada visita rende +R$11
## da placa que fica
## firme no muro.

const PRECO_PREGO := 766
const GORJETA_PREGO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PREGO):
		return false
	comprada = true
	return true

static func gorjeta_prego() -> int:
	if comprada:
		return GORJETA_PREGO
	return 0
