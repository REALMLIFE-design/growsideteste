extends RefCounted
class_name CordinhaDaRifa

## Fatia 785: cada visita rende +R$11
## a cordinha que pendurava os numeros e o sorteio ficava na vista de todos

const PRECO_CORDINHA := 1213
const GORJETA_CORDINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORDINHA):
		return false
	comprada = true
	return true

static func gorjeta_cordinha() -> int:
	if comprada:
		return GORJETA_CORDINHA
	return 0
