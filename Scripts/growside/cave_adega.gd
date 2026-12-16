extends RefCounted
class_name CaveDaAdega

## Fatia 622: a cave trancada
## onde o melhor dorme, comprada
## por R$724: cada visita rende +R$11
## da garrafa que espera
## o momento.

const PRECO_CAVE := 724
const GORJETA_CAVE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAVE):
		return false
	comprada = true
	return true

static func gorjeta_cave() -> int:
	if comprada:
		return GORJETA_CAVE
	return 0
