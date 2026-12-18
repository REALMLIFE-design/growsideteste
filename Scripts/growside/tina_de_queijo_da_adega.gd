class_name TinaDeQueijoDaAdega
extends RefCounted

## Fatia 2155: a tina de queijo da adega coalhava o leite da manhã na tina de sempre e cada visita rendia prata

const PRECO_TINAQUEIJO := 5314
const GORJETA_TINAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TINAQUEIJO)
	comprada = true

static func gorjeta_tinaqueijo() -> int:
	return GORJETA_TINAQUEIJO if comprada else 0
