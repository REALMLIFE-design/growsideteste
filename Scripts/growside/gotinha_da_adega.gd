extends RefCounted
class_name GotinhaDaAdega

## Fatia 844: cada visita rende +R$11
## a gotinha que o dono da adega guardava no fundo da garrafa pro fregues da confianca

const PRECO_GOTINHA := 1390
const GORJETA_GOTINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GOTINHA):
		return false
	comprada = true
	return true

static func gorjeta_gotinha() -> int:
	if comprada:
		return GORJETA_GOTINHA
	return 0
