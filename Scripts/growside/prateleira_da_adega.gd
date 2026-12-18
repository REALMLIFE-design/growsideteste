class_name PrateleiraDaAdega
extends RefCounted

## Fatia 1710: a prateleira da adega exibia as garrafas raras de trás do balcão e o fregues que olhava a prateleira da adega pedia a história de cada rótulo e cada visita rendia prata

const PRECO_prateleira := 3979
const GORJETA_prateleira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_prateleira)
	comprada = true

static func gorjeta_prateleira() -> int:
	return GORJETA_prateleira if comprada else 0
