extends RefCounted
class_name TecidoDoTetoDoTaxi

## Fatia 545: o tecido novo do teto do taxi,
## comprado por R$493: cada corrida rende +R$11
## da gorjeta do passageiro que olha pra cima e
## aprova.

const PRECO_TECIDO := 493
const GORJETA_TECIDO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TECIDO):
		return false
	comprada = true
	return true

static func gorjeta_tecido() -> int:
	if comprada:
		return GORJETA_TECIDO
	return 0
