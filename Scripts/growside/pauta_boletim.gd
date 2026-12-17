extends RefCounted
class_name PautaDoBoletim

## Fatia 725: cada nota rende +R$11
## a pauta que mantinha a conta alinhada na lousa

const PRECO_PAUTA := 1033
const GORJETA_PAUTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PAUTA):
		return false
	comprada = true
	return true

static func gorjeta_pauta() -> int:
	if comprada:
		return GORJETA_PAUTA
	return 0
