class_name TamboreteDoBar
extends RefCounted

## Fatia 2393: Tamborete girando no balcao do bar e cada visita rendia prata

const PRECO_tamborete := 6028
const GORJETA_tamborete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tamborete)
	comprada = true

static func gorjeta_tamborete() -> int:
	return GORJETA_tamborete if comprada else 0
