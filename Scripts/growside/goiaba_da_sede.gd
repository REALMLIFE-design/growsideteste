extends RefCounted
class_name GoiabaDaSede

## Fatia 868: cada visita rende +R$11
## a goiaba doce que matava a sede na volta da praça

const PRECO_GOIABA := 1462
const GORJETA_GOIABA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GOIABA):
		return false
	comprada = true
	return true

static func gorjeta_goiaba() -> int:
	if comprada:
		return GORJETA_GOIABA
	return 0
