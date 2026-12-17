extends RefCounted
class_name FiltroDoOleo

## Fatia 556: o filtro novo que deixa o oleo da
## troca limpando por mais tempo, comprado por
## R$526: cada troca de oleo rende +R$11 da
## gorjeta do motor que ronrona.

const PRECO_FILTRO := 526
const GORJETA_FILTRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FILTRO):
		return false
	comprada = true
	return true

static func gorjeta_filtro() -> int:
	if comprada:
		return GORJETA_FILTRO
	return 0
