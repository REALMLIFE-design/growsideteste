extends RefCounted
class_name GolesinhoDoOleo

## Fatia 859: cada visita rende +R$11
## o golesinho que matava a sede na oficina entre uma troca de óleo e outra

const PRECO_GOLESINHO := 1435
const GORJETA_GOLESINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GOLESINHO):
		return false
	comprada = true
	return true

static func gorjeta_golesinho() -> int:
	if comprada:
		return GORJETA_GOLESINHO
	return 0
