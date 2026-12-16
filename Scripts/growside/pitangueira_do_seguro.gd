extends RefCounted
class_name PitangueiraDoSeguro

## Fatia 873: cada visita rende +R$11
## a pitangueira que dava sombra na fila da seguradora

const PRECO_PITANGUEIRA := 1477
const GORJETA_PITANGUEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PITANGUEIRA):
		return false
	comprada = true
	return true

static func gorjeta_pitangueira() -> int:
	if comprada:
		return GORJETA_PITANGUEIRA
	return 0
