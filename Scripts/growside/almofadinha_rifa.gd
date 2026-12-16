extends RefCounted
class_name AlmofadinhaDaRifa

## Fatia 746: cada visita rende +R$11
## a almofadinha que era o premio que todo mundo queria tirar

const PRECO_ALMOFADINHA := 1096
const GORJETA_ALMOFADINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALMOFADINHA):
		return false
	comprada = true
	return true

static func gorjeta_almofadinha() -> int:
	if comprada:
		return GORJETA_ALMOFADINHA
	return 0
