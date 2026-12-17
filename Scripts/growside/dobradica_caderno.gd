extends RefCounted
class_name DobradiçaDoCaderno

## Fatia 453: a dobradiça de latão que prende a capa do caderninho,
## comprada no celular por R$234: caderno que abre sem estalar no
## balcão rende +R$9 de gorjeta da capa firme.

const PRECO_DOBRADICA := 234
const GORJETA_DOBRADICA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DOBRADICA):
		return false
	comprada = true
	return true

static func gorjeta_dobradica() -> int:
	if comprada:
		return GORJETA_DOBRADICA
	return 0
