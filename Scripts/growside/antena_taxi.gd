extends RefCounted
class_name AntenaDoTaxi

## Fatia 312: a anteninha de bolinha que o Nino rosca no teto do
## carro, comprada no celular por R$210: cada corrida rende a gorjeta
## do passageiro que curte o som da antena.

const PRECO_ANTENA := 210
const GORJETA_POR_CORRIDA := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ANTENA):
		return false
	comprada = true
	return true

static func gorjeta_som() -> int:
	if comprada:
		return GORJETA_POR_CORRIDA
	return 0
