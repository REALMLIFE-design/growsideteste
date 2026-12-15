extends RefCounted
class_name BoloDonaSol

## Fatia 215: o bolo que a vó manda pra Dona Sol junto do pacote,
## comprado na Loja por R$260: cada entrega na casa da Dona Sol
## paga R$12 de gorjeta — doce de vó abre sorriso, e sorriso
## deixa a gorjeta na mesa.

const PRECO_BOLO := 260
const GORJETA_EXTRA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLO):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
