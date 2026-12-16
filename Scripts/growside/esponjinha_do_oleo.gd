extends RefCounted
class_name EsponjinhaDoOleo

## Fatia 846: cada visita rende +R$11
## a esponjinha que secava a pingadeira do oleo antes de manchar o chao da oficina

const PRECO_ESPONJINHA := 1396
const GORJETA_ESPONJINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPONJINHA):
		return false
	comprada = true
	return true

static func gorjeta_esponjinha() -> int:
	if comprada:
		return GORJETA_ESPONJINHA
	return 0
