class_name TigelaDoPaoDoBar
extends RefCounted

## Fatia 3088: a tigela do pao do bar de barro fundo guardava os pedaços do dia no canto do balcao e a visita que pegou da tigela do pao enxugou o caldo até o fundo do prato e cada visita rendia prata

const PRECO_TIGELAPAO := 8113
const GORJETA_TIGELAPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELAPAO)
	comprada = true

static func gorjeta_tigelapao() -> int:
	return GORJETA_TIGELAPAO if comprada else 0
