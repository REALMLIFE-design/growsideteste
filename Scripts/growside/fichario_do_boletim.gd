extends RefCounted
class_name FicharioDoBoletim

## Fatia 553: o fichario de aco que arquiva o boletim
## do bico por ordem de vencimento, comprado por
## R$517: cada fechamento de conta rende +R$11 da
## gorjeta da papelada que nunca se perde.

const PRECO_FICHARIO := 517
const GORJETA_FICHARIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHARIO):
		return false
	comprada = true
	return true

static func gorjeta_fichario() -> int:
	if comprada:
		return GORJETA_FICHARIO
	return 0
