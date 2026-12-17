extends RefCounted
class_name BananeiraDoQuintal

## Fatia 841: cada visita rende +R$11
## a bananeira do fundo do quintal que dava o cacho pra vizinhanca inteira

const PRECO_BANANEIRA := 1381
const GORJETA_BANANEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANANEIRA):
		return false
	comprada = true
	return true

static func gorjeta_bananeira() -> int:
	if comprada:
		return GORJETA_BANANEIRA
	return 0
