class_name GamelaDeGeloDoBar
extends RefCounted

## Fatia 2118: a gamela de gelo do bar resfriou a rodada da tarde com a barra congelando de sempre e o fregues que pescou a cerveja na gamela de gelo do bar e cada visita rendia prata

const PRECO_GAMAGELO := 5203
const GORJETA_GAMAGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMAGELO)
	comprada = true

static func gorjeta_gamgelo() -> int:
	return GORJETA_GAMAGELO if comprada else 0
