extends RefCounted
class_name PizarraDoBar

## Fatia 529: a pizarra de giz preto onde o precinho do dia
## fica escrito a mao, comprada por R$445: cada rodada servida
## com o preço da pizarra rende +R$11 da gorjeta de quem
## confere o preço no quadro.

const PRECO_PIZARRA := 445
const GORJETA_PIZARRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PIZARRA):
		return false
	comprada = true
	return true

static func gorjeta_pizarra() -> int:
	if comprada:
		return GORJETA_PIZARRA
	return 0
