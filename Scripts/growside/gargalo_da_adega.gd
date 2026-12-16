extends RefCounted
class_name GargaloDaAdega

## Fatia 870: cada visita rende +R$11
## o gargalo estreito que guardava a última gelada da adega

const PRECO_GARGALO := 1468
const GORJETA_GARGALO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GARGALO):
		return false
	comprada = true
	return true

static func gorjeta_gargalo() -> int:
	if comprada:
		return GORJETA_GARGALO
	return 0
