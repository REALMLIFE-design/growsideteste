class_name GaleaoDoBoletim
extends RefCounted

const PRECO_GALEAO := 1582
const GORJETA_GALEAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GALEAO)
	comprada = true

static func gorjeta_galeao() -> int:
	return GORJETA_GALEAO if comprada else 0
