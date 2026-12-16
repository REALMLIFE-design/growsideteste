extends RefCounted
class_name RaspadinhaDaRifa

## Fatia 720: cada rifa rende +R$11
## a raspadinha que saia com a moeda do troco

const PRECO_RASPADINHA := 1018
const GORJETA_RASPADINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RASPADINHA):
		return false
	comprada = true
	return true

static func gorjeta_raspadinha() -> int:
	if comprada:
		return GORJETA_RASPADINHA
	return 0
