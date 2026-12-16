extends RefCounted
class_name CintoDoPassageiro

## Fatia 445: o cinto limpo e sem torção no banco do carona, comprado
## no celular por R$231: passageiro que engata o cinto sem reclamar
## rende +R$9 de gorjeta da corrida segura.

const PRECO_CINTO := 231
const GORJETA_CINTO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CINTO):
		return false
	comprada = true
	return true

static func gorjeta_cinto() -> int:
	if comprada:
		return GORJETA_CINTO
	return 0
