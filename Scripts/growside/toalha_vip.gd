extends RefCounted
class_name ToalhaDoVip

## Fatia 601: a toalha de linho bordada
## que cobre a mesa do camarote, comprada
## por R$661: cada visita rende +R$11
## do fregues que almoça com punho
## na mesa de veludo.

const PRECO_TOALHA := 661
const GORJETA_TOALHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOALHA):
		return false
	comprada = true
	return true

static func gorjeta_toalha() -> int:
	if comprada:
		return GORJETA_TOALHA
	return 0
