class_name EstanteDeBarrisDaAdega
extends RefCounted

## Fatia 2075: a estante de barris da adega empilhou o estoque do mês com a madeira verde de sempre e o fregues que pediu da estante de barris da adega e cada visita rendia prata

const PRECO_ESTBARRIS := 5074
const GORJETA_ESTBARRIS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTBARRIS)
	comprada = true

static func gorjeta_estbarris() -> int:
	return GORJETA_ESTBARRIS if comprada else 0
