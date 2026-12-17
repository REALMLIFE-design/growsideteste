extends RefCounted
class_name CorujaDoBoletim

## Fatia 856: cada visita rende +R$11
## a coruja de papel que ficou pousada no canto do boletim vigiando as notas

const PRECO_CORUJA := 1426
const GORJETA_CORUJA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORUJA):
		return false
	comprada = true
	return true

static func gorjeta_coruja() -> int:
	if comprada:
		return GORJETA_CORUJA
	return 0
