extends RefCounted
class_name PipoquinhaDaSede

## Fatia 789: cada visita rende +R$11
## a pipoquinha que estourava no fogao e a roda ficava ate tarde

const PRECO_PIPOQUINHA := 1225
const GORJETA_PIPOQUINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PIPOQUINHA):
		return false
	comprada = true
	return true

static func gorjeta_pipoquinha() -> int:
	if comprada:
		return GORJETA_PIPOQUINHA
	return 0
