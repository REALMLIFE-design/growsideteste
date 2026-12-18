class_name GeladeiraDaAdega
extends RefCounted

## Fatia 1640: a geladeira da adega gelava o vinho branco do fim de tarde do balcão e o fregues que pedia o vinho da geladeira levava a garrafa estalando de fria e cada visita rendia prata

const PRECO_geladeira := 3769
const GORJETA_geladeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_geladeira)
	comprada = true

static func gorjeta_geladeira() -> int:
	return GORJETA_geladeira if comprada else 0
