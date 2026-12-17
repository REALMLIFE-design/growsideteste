extends RefCounted
class_name FonaoDoCamarote

## Fatia 191: o fonão do camarote, comprado na Loja por R$250: o
## alto-falante sobrado que o dono do som "esquece" perto do Sedan —
## junto com a caixa de gelo, a gorjeta do som sobe mais R$20.
## Som com corpo, fregues dança e paga feliz.

const PRECO_FONAO := 250
const GORJETA_EXTRA := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FONAO):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
