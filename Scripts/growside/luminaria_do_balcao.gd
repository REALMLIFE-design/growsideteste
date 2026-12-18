class_name LuminariaDoBalcao
extends RefCounted

## Fatia 2068: a luminaria do balcao alumiou a rodada com a lampada morna de sempre e o fregues que brindou sob a luminaria do balcao e cada visita rendia prata

const PRECO_LUMBALCAO := 5053
const GORJETA_LUMBALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUMBALCAO)
	comprada = true

static func gorjeta_lumbalcao() -> int:
	return GORJETA_LUMBALCAO if comprada else 0
