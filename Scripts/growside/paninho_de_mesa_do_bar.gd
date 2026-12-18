class_name PaninhoDeMesaDoBar
extends RefCounted

## Fatia 2693: o paninho de mesa do bar de toalha quadriculada, pano que cobria a mesa seis e o romance da mesa sete

const PRECO_PANINHOMESA := 6928
const GORJETA_PANINHOMESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOMESA)
	comprada = true

static func gorjeta_paninhomesa() -> int:
	return GORJETA_PANINHOMESA if comprada else 0
