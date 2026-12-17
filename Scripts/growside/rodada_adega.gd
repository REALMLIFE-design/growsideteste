extends RefCounted
class_name RodadaDaAdega

## Fatia 661: cada visita rende +R$11
## a rodada que ninguem deixava passar

const PRECO_RODADA := 841
const GORJETA_RODADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RODADA):
		return false
	comprada = true
	return true

static func gorjeta_rodada() -> int:
	if comprada:
		return GORJETA_RODADA
	return 0
