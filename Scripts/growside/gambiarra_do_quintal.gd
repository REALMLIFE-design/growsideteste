extends RefCounted
class_name GambiarraDoQuintal

## Fatia 815: cada visita rende +R$11
## a gambiarra de fio e sarrafo que segurava o quintal em pe

const PRECO_GAMBIARRA := 1303
const GORJETA_GAMBIARRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAMBIARRA):
		return false
	comprada = true
	return true

static func gorjeta_gambiarra() -> int:
	if comprada:
		return GORJETA_GAMBIARRA
	return 0
