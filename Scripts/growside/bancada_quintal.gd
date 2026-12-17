extends RefCounted
class_name BancadaDoQuintal

## Fatia 619: a bancada de madeira
## onde tudo e preparado, comprada
## por R$715: cada visita rende +R$11
## do jeitinho que a mao
## faz.

const PRECO_BANCADA := 715
const GORJETA_BANCADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANCADA):
		return false
	comprada = true
	return true

static func gorjeta_bancada() -> int:
	if comprada:
		return GORJETA_BANCADA
	return 0
