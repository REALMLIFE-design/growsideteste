extends RefCounted
class_name LetreiroDaPlaca

## Fatia 584: o letreiro pintado a mao que
## ilumina a placa da esquina, comprado por
## R$610: cada visita rende +R$11 da leitura
## do fregues que achou o nome bonito.

const PRECO_LETREIRO := 610
const GORJETA_LETREIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LETREIRO):
		return false
	comprada = true
	return true

static func gorjeta_letreiro() -> int:
	if comprada:
		return GORJETA_LETREIRO
	return 0
