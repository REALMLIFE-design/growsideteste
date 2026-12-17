extends RefCounted
class_name ToalhinhaDaBanca

## Fatia 516: a toalhinha xadrez que cobre a banca do
## ponto na feira, comprado por R$406: cada prosa na banca
## com a toalha esticada rende +R$11 da gorjeta do freguês
## que senta pra conversar à vontade.

const PRECO_TOALHINHA := 406
const GORJETA_TOALHINHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TOALHINHA):
		return false
	comprado = true
	return true

static func gorjeta_toalhinha() -> int:
	if comprado:
		return GORJETA_TOALHINHA
	return 0
