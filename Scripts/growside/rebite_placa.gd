extends RefCounted
class_name RebiteDaPlaca

## Fatia 766: cada visita rende +R$11
## o rebite de cobre que segurava a placa contra vento e tempo

const PRECO_REBITE := 1156
const GORJETA_REBITE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REBITE):
		return false
	comprada = true
	return true

static func gorjeta_rebite() -> int:
	if comprada:
		return GORJETA_REBITE
	return 0
