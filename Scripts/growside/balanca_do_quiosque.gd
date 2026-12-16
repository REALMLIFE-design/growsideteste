extends RefCounted
class_name BalancaDoQuiosque

## Fatia 496: a balança de mola certeira do quiosque de
## fruta, comprada por R$346: cada venda com o peso na
## medida rende +R$10 da confiança da freguesa que volta
## porque não leva prejuízo no prato.

const PRECO_BALANCA := 346
const GORJETA_BALANCA := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BALANCA):
		return false
	comprado = true
	return true

static func gorjeta_balanca() -> int:
	if comprado:
		return GORJETA_BALANCA
	return 0
