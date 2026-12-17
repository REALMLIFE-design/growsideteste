extends RefCounted
class_name FitaDaVirada

## Fatia 567: a fita de cetim dourado que fica
## pendurada na porta da virada, comprada por
## R$559: cada virada rende +R$11 da gorjeta do
## vizinho que elogiou o laço bem dado.

const PRECO_FITA := 559
const GORJETA_FITA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func gorjeta_fita() -> int:
	if comprada:
		return GORJETA_FITA
	return 0
