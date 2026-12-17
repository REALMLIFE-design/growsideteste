extends RefCounted
class_name EstencilDaPlaca

## Fatia 832: cada visita rende +R$11
## o estencil de cartolina que deixava a letra da placa toda igual

const PRECO_ESTENCIL := 1354
const GORJETA_ESTENCIL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTENCIL):
		return false
	comprada = true
	return true

static func gorjeta_estencil() -> int:
	if comprada:
		return GORJETA_ESTENCIL
	return 0
