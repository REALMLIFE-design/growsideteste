extends RefCounted
class_name GanchoDaPlaca

## Fatia 688: cada visita rende +R$11
## o gancho que nunca deixou a placa cair

const PRECO_GANCHO := 922
const GORJETA_GANCHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GANCHO):
		return false
	comprada = true
	return true

static func gorjeta_gancho() -> int:
	if comprada:
		return GORJETA_GANCHO
	return 0
