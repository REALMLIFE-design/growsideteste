extends RefCounted
class_name EcoDoEventos

## Fatia 719: cada evento rende +R$11
## o eco da festa que voltava do palco

const PRECO_ECO := 1015
const GORJETA_ECO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ECO):
		return false
	comprada = true
	return true

static func gorjeta_eco() -> int:
	if comprada:
		return GORJETA_ECO
	return 0
