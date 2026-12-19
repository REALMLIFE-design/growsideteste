class_name PaDoQuintal
extends RefCounted

## Fatia 3692: Pa do Quintal, O pa do quintal cavava o canteiro para as mudas da tarde..

const PRECO_CAVA := 9355
const GORJETA_CAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVA)
	comprada = true

static func gorjeta_cava() -> int:
	return GORJETA_CAVA if comprada else 0
