class_name CuteloDaRifa
extends RefCounted

const PRECO_CUTELO := 1843
const GORJETA_CUTELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUTELO)
	comprada = true

static func gorjeta_cutelo() -> int:
	return GORJETA_CUTELO if comprada else 0
