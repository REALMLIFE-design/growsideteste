class_name IsqueiroDaAdega
extends RefCounted

## Fatia 2290: isqueiro da adega que acendia o papo e cada visita rendia prata

const PRECO_ISQ := 5719
const GORJETA_ISQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ISQ)
	comprada = true

static func gorjeta_isqueiro() -> int:
	return GORJETA_ISQ if comprada else 0
