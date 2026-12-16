extends RefCounted
class_name BotijaDoOleo

## Fatia 820: cada visita rende +R$11
## a botija de oleo escondida atras da porta do motor

const PRECO_BOTIJA := 1318
const GORJETA_BOTIJA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOTIJA):
		return false
	comprada = true
	return true

static func gorjeta_botija() -> int:
	if comprada:
		return GORJETA_BOTIJA
	return 0
