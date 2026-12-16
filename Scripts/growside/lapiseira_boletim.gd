extends RefCounted
class_name LapiseiraDoBoletim

## Fatia 582: a lapiseira de precisao que
## preenche o boletim ponto a ponto, comprada
## por R$604: cada visita rende +R$11 da nota
## do apostador que marcou sem rasurar.

const PRECO_LAPISEIRA := 604
const GORJETA_LAPISEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAPISEIRA):
		return false
	comprada = true
	return true

static func gorjeta_lapiseira() -> int:
	if comprada:
		return GORJETA_LAPISEIRA
	return 0
