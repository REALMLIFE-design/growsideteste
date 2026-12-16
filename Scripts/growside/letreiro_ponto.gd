extends RefCounted
class_name LetreiroDoPonto

## Fatia 618: o letreiro gigante
## que acende a esquina toda, comprado
## por R$712: cada visita rende +R$11
## do nome que brilha
## longe.

const PRECO_LETREIRO := 712
const GORJETA_LETREIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LETREIRO):
		return false
	comprada = true
	return true

static func gorjeta_letreiro() -> int:
	if comprada:
		return GORJETA_LETREIRO
	return 0
