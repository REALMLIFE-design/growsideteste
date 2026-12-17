extends RefCounted
class_name TanqueDoQuintal

## Fatia 593: o tanque de cimento que
## guarda a chuva da semana, comprado por
## R$637: cada visita rende +R$11 da
## rega garantida no dia de sol.

const PRECO_TANQUE := 637
const GORJETA_TANQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TANQUE):
		return false
	comprada = true
	return true

static func gorjeta_tanque() -> int:
	if comprada:
		return GORJETA_TANQUE
	return 0
