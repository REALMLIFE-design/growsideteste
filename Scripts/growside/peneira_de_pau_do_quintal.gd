class_name PeneiraDePauDoQuintal
extends RefCounted

## Fatia 2691: a peneira de pau do quintal ajeitada no aro do arco, pano de crivo que separava o farelo do trigo

const PRECO_PENEIRAPAU := 6922
const GORJETA_PENEIRAPAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRAPAU)
	comprada = true

static func gorjeta_peneirapau() -> int:
	return GORJETA_PENEIRAPAU if comprada else 0
