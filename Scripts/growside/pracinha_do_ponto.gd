extends RefCounted
class_name PracinhaDoPonto

## Fatia 866: cada visita rende +R$11
## a pracinha em frente ao ponto onde o pessoal fazia fila sentada

const PRECO_PRACINHA := 1456
const GORJETA_PRACINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRACINHA):
		return false
	comprada = true
	return true

static func gorjeta_pracinha() -> int:
	if comprada:
		return GORJETA_PRACINHA
	return 0
