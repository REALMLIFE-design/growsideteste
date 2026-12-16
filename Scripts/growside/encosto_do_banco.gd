extends RefCounted
class_name EncostoDoBanco

## Fatia 532: o encosto de espuma nova no banco de trás
## do taxi, comprado por R$454: cada corrida rende +R$11
## da gorjeta do passageiro confortavel no banco.

const PRECO_ENCOSTO := 454
const GORJETA_ENCOSTO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ENCOSTO):
		return false
	comprada = true
	return true

static func gorjeta_encosto() -> int:
	if comprada:
		return GORJETA_ENCOSTO
	return 0
