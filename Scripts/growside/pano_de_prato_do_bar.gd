class_name PanoDePratoDoBar
extends RefCounted

## Fatia 2853: o pano de prato do bar secava no varal da copa com a vela do bordado da esposa do dono do bar e a visita que enxugava o copo no pano de prato elogiava o bordado da letra e cada visita rendia prata

const PRECO_PANOPRATO := 7408
const GORJETA_PANOPRATO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANOPRATO)
	comprada = true

static func gorjeta_panoprato() -> int:
	return GORJETA_PANOPRATO if comprada else 0
