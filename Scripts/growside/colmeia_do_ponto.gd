class_name ColmeiaDoPonto
extends RefCounted

const PRECO_COLMEIA := 1612
const GORJETA_COLMEIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLMEIA)
	comprada = true

static func gorjeta_colmeia() -> int:
	return GORJETA_COLMEIA if comprada else 0
