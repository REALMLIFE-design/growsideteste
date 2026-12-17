class_name CetroDoChefao
extends RefCounted

const PRECO_CETRO := 2230
const GORJETA_CETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CETRO)
	comprada = true

static func gorjeta_cetro() -> int:
	return GORJETA_CETRO if comprada else 0
