class_name TricotaDaAdega
extends RefCounted

const PRECO_TRICOTA := 2494
const GORJETA_TRICOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRICOTA)
	comprada = true

static func gorjeta_adega() -> int:
	return GORJETA_TRICOTA if comprada else 0
