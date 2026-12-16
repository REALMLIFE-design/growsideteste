extends RefCounted
class_name BicoDoOleo

## Fatia 650: cada visita rende +R$11
## o bico que nao deixava escorrer uma gota

const PRECO_BICO := 808
const GORJETA_BICO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BICO):
		return false
	comprada = true
	return true

static func gorjeta_bico() -> int:
	if comprada:
		return GORJETA_BICO
	return 0
