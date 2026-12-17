extends RefCounted
class_name FitaDeLuzDoBaile

## Fatia 508: a fita de luz de pisca-pisca pendurada no
## isopor do set do baile, comprada por R$382: cada gelada
## vendida com o set piscando rende +R$11 da gorjeta do
## freguês que dança comprando.

const PRECO_FITA := 382
const GORJETA_FITA := 11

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
