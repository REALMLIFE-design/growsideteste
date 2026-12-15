extends RefCounted
class_name LuvaDoCobrador

## Fatia 207: a luva do cobrador, comprada na Loja por R$230: a
## luva de couro que protege a mao na hora de bater o dinheiro —
## com o estojo do cobrador, o bico da catraca paga R$10 a mais.
## Mao firme, troco certo.

const PRECO_LUVA := 230
const GORJETA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
