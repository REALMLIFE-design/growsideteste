extends RefCounted
class_name CaniveteDoLaranja

## Fatia 417: o canivetezinho que abre a casca da laranja numa volta
## só, comprado no celular por R$230: descascada rápida rende a
## gorjeta do canivete a cada bico do laranja.

const PRECO_CANIVETE := 230
const GORJETA_DESCASCAR := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANIVETE):
		return false
	comprada = true
	return true

static func gorjeta_descascar() -> int:
	if comprada:
		return GORJETA_DESCASCAR
	return 0
