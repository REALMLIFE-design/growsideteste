extends RefCounted
class_name GizDaPlaca

## Fatia 858: cada visita rende +R$11
## o giz branco que riscava o preço na placa quando o estoque virava

const PRECO_GIZ := 1432
const GORJETA_GIZ := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GIZ):
		return false
	comprada = true
	return true

static func gorjeta_giz() -> int:
	if comprada:
		return GORJETA_GIZ
	return 0
