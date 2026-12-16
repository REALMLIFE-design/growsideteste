extends RefCounted
class_name GuardaVinho

## Fatia 635: o guarda-vinho que
## o tio jurava ser cofre, comprado
## por R$763: cada visita rende +R$11
## da colar que nunca
## perde a conta.

const PRECO_GUARDA := 763
const GORJETA_GUARDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDA):
		return false
	comprada = true
	return true

static func gorjeta_guarda() -> int:
	if comprada:
		return GORJETA_GUARDA
	return 0
