extends RefCounted
class_name BancaDoPonto

## Fatia 657: cada visita rende +R$11
## a banca que abria antes do sol

const PRECO_BANCA := 829
const GORJETA_BANCA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANCA):
		return false
	comprada = true
	return true

static func gorjeta_banca() -> int:
	if comprada:
		return GORJETA_BANCA
	return 0
