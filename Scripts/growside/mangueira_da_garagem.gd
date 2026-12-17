extends RefCounted
class_name MangueiraDaGaragem

## Fatia 548: a mangueira de espiral que nao embola
## no chao da garagem, comprada por R$502: cada
## lavagem rende +R$11 da gorjeta do carro enxaguado
## sem ponto de poeira.

const PRECO_MANGUEIRA := 502
const GORJETA_MANGUEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MANGUEIRA):
		return false
	comprada = true
	return true

static func gorjeta_mangueira() -> int:
	if comprada:
		return GORJETA_MANGUEIRA
	return 0
