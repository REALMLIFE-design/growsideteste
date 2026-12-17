extends RefCounted
class_name PoteDeBiscoitoDaSede

## Fatia 519: o pote de biscoito que a Dona Neusa enche toda
## semana, comprado por R$415: cada renda da sede com o pote
## cheio na mesa rende +R$11 da gorjeta do biscoito com cafe.

const PRECO_POTE := 415
const GORJETA_BISCOITO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_POTE):
		return false
	comprado = true
	return true

static func gorjeta_biscoito() -> int:
	if comprado:
		return GORJETA_BISCOITO
	return 0
