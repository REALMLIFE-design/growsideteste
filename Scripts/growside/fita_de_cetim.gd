extends RefCounted
class_name FitaDeCetim

## Fatia 491: a fita de cetim que amarra o caderninho do
## fiado, comprada por R$331: cada quitação com a folha
## bem amarrada e o laço no lugar rende +R$10 da
## gentileza do papel que não desmancha.

const PRECO_FITA := 331
const GORJETA_FITA := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprado = true
	return true

static func gorjeta_fita() -> int:
	if comprado:
		return GORJETA_FITA
	return 0
