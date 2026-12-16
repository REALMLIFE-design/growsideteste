extends RefCounted
class_name BalaoDoEvento

## Fatia 576: o balao de festa junina que
## enche o salao do evento, comprado por
## R$586: cada visita rende +R$11 da alegria
## do convidado que ganhou o balao de lembranca.

const PRECO_BALAO := 586
const GORJETA_BALAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALAO):
		return false
	comprada = true
	return true

static func gorjeta_balao() -> int:
	if comprada:
		return GORJETA_BALAO
	return 0
