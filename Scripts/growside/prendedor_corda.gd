extends RefCounted
class_name PrendedorDaCorda

## Fatia 367: o prendedor de madeira que segura a roupa no varal
## da lavagem, comprado no celular por R$250: com a roupa firmemente
## presa, cada lavagem rende o bônus da roupa bem seca.

const PRECO_PRENDEDOR := 250
const BONUS_ROUPA_SECA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRENDEDOR):
		return false
	comprada = true
	return true

static func roupa_seca() -> int:
	if comprada:
		return BONUS_ROUPA_SECA
	return 0
