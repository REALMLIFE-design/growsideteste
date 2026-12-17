extends RefCounted
class_name ApontadorDoBoletim

## Fatia 540: o apontador de lapiseira que deixa o lápis
## pronto pra conferir a conta, comprado por R$478: cada
## boletim fechado rende +R$11 da gorjeta da conferência
## afiada até a ponta.

const PRECO_APONTADOR := 478
const GORJETA_APONTADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_APONTADOR):
		return false
	comprada = true
	return true

static func gorjeta_apontador() -> int:
	if comprada:
		return GORJETA_APONTADOR
	return 0
