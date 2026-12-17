class_name PeiaDoChefao
extends RefCounted

const PRECO_PEIA := 1846
const GORJETA_PEIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEIA)
	comprada = true

static func gorjeta_peia() -> int:
	return GORJETA_PEIA if comprada else 0
