extends RefCounted
class_name TigelaDoSaque

## Fatia 528: a tigela de porcelana que recebe as moedas
## contadas no saque, comprada por R$442: cada saque contado
## na tigela rende +R$11 da gorjeta da moeda que não cai no
## chão.

const PRECO_TIGELA := 442
const GORJETA_TIGELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TIGELA):
		return false
	comprada = true
	return true

static func gorjeta_tigela() -> int:
	if comprada:
		return GORJETA_TIGELA
	return 0
