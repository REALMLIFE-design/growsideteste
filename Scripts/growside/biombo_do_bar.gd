class_name BiomboDoBar
extends RefCounted

## Fatia 1973: o biombo do bar separava a mesa do fundo do corre do balcao com a madeira riscada de sempre e o fregues que sentava no biombo do bar contava a vida sem plateia e cada visita rendia prata

const PRECO_BIOMBO := 4768
const GORJETA_BIOMBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BIOMBO)
	comprada = true

static func gorjeta_biombo() -> int:
	return GORJETA_BIOMBO if comprada else 0
