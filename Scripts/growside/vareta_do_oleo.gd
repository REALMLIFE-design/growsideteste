extends RefCounted
class_name VaretaDoOleo

## Fatia 572: a vareta de medição com marca
## nova que aponta o óleo na medida certa,
## comprada por R$574: cada revisão rende +R$11
## da gorjeta do motor que nunca travou por
## falta de óleo.

const PRECO_VARETA := 574
const GORJETA_VARETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VARETA):
		return false
	comprada = true
	return true

static func gorjeta_vareta() -> int:
	if comprada:
		return GORJETA_VARETA
	return 0
