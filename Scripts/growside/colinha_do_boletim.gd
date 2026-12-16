extends RefCounted
class_name ColinhaDoBoletim

## Fatia 869: cada visita rende +R$11
## a colinha dobrada que salvava a media no fim do bimestre

const PRECO_COLINHA := 1465
const GORJETA_COLINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COLINHA):
		return false
	comprada = true
	return true

static func gorjeta_colinha() -> int:
	if comprada:
		return GORJETA_COLINHA
	return 0
