extends RefCounted
class_name VelaDoMotor

## Fatia 447: o jogo de velas de ignição novas na caixa, comprado no
## celular por R$244: motor que pega de primeira no teste do mecânico
## rende +R$11 de gorjeta do arranque redondo.

const PRECO_VELA := 244
const GORJETA_VELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VELA):
		return false
	comprada = true
	return true

static func gorjeta_vela() -> int:
	if comprada:
		return GORJETA_VELA
	return 0
