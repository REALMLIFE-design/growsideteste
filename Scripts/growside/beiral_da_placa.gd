class_name BeiralDaPlaca
extends RefCounted

const PRECO_BEIRAL := 2209
const GORJETA_BEIRAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BEIRAL)
	comprada = true

static func gorjeta_beiral() -> int:
	return GORJETA_BEIRAL if comprada else 0
