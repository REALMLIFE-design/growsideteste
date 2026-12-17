class_name PescocaDaAdega
extends RefCounted

const PRECO_PESCOCA := 1546
const GORJETA_PESCOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESCOCA)
	comprada = true

static func gorjeta_pescoca() -> int:
	return GORJETA_PESCOCA if comprada else 0
