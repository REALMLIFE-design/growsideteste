extends RefCounted
class_name CanetinhaDoBoletim

## Fatia 500: a canetinha fluorescente que marca a conta
## do boletim, comprada por R$358: cada boletim fechado
## com a marca amarela no valor rende +R$11 da vaidade de
## quem confere a grana brilhando no papel.

const PRECO_CANETINHA := 358
const GORJETA_CANETINHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CANETINHA):
		return false
	comprado = true
	return true

static func gorjeta_canetinha() -> int:
	if comprado:
		return GORJETA_CANETINHA
	return 0
