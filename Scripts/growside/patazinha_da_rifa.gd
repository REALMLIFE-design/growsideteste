extends RefCounted
class_name PatazinhaDaRifa

## Fatia 812: cada visita rende +R$11
## a patazinha de galinha que ciscava o numero sorteado

const PRECO_PATAZINHA := 1294
const GORJETA_PATAZINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PATAZINHA):
		return false
	comprada = true
	return true

static func gorjeta_patazinha() -> int:
	if comprada:
		return GORJETA_PATAZINHA
	return 0
