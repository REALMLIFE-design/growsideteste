class_name JaezDaSorte
extends RefCounted

const PRECO_JAEZ := 1912
const GORJETA_JAEZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JAEZ)
	comprada = true

static func gorjeta_jaez() -> int:
	return GORJETA_JAEZ if comprada else 0
