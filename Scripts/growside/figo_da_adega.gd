class_name FigoDaAdega
extends RefCounted

## Fatia 1905: o figo da adega chegava em calda no pote do balcão da sobremesa e o fregues que provava o figo da adega pedia a dose do sul pra lavar o doce e cada visita rendia prata

const PRECO_figo := 4564
const GORJETA_figo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_figo)
	comprada = true

static func gorjeta_figo() -> int:
	return GORJETA_figo if comprada else 0
