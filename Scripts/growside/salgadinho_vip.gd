extends RefCounted
class_name SalgadinhoDoVip

## Fatia 757: cada visita rende +R$11
## o salgadinho quente que chegava na mesa sem ninguem pedir

const PRECO_SALGADINHO := 1129
const GORJETA_SALGADINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SALGADINHO):
		return false
	comprada = true
	return true

static func gorjeta_salgadinho() -> int:
	if comprada:
		return GORJETA_SALGADINHO
	return 0
