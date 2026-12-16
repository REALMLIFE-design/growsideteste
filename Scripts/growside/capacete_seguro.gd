extends RefCounted
class_name CapaceteDoSeguro

## Fatia 729: cada atendimento rende +R$11
## o capacete que ia junto na guinada sem pedir nada

const PRECO_CAPACETE := 1045
const GORJETA_CAPACETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPACETE):
		return false
	comprada = true
	return true

static func gorjeta_capacete() -> int:
	if comprada:
		return GORJETA_CAPACETE
	return 0
