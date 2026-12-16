extends RefCounted
class_name ConfeteDoEvento

## Fatia 589: o saquinho de confete que
## cai como chuva de papel, comprado por
## R$625: cada visita rende +R$11 da
## alegria do convidado coberto de purpurina.

const PRECO_CONFETE := 625
const GORJETA_CONFETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CONFETE):
		return false
	comprada = true
	return true

static func gorjeta_confete() -> int:
	if comprada:
		return GORJETA_CONFETE
	return 0
