class_name CanecoDaSede
extends RefCounted

const PRECO_CANECO := 1933
const GORJETA_CANECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECO)
	comprada = true

static func gorjeta_caneco() -> int:
	return GORJETA_CANECO if comprada else 0
