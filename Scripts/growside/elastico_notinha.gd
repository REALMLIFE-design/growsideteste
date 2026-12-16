extends RefCounted
class_name ElásticoDaNotinha

## Fatia 434: o elástico de bolha que prende a notinha enrolada no
## cofre, comprado no celular por R$220: cada guardada com a notinha
## presa rende +R$7 de gorjeta do papel arrumadinho.

const PRECO_ELASTICO := 220
const GORJETA_ELASTICO := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ELASTICO):
		return false
	comprada = true
	return true

static func gorjeta_elastico() -> int:
	if comprada:
		return GORJETA_ELASTICO
	return 0
