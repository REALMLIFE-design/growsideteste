class_name CartomanteDaSorte
extends RefCounted

const PRECO_CARTOMANTE := 2140
const GORJETA_CARTOMANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTOMANTE)
	comprada = true

static func gorjeta_cartomante() -> int:
	return GORJETA_CARTOMANTE if comprada else 0
