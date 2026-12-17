class_name ComeComeDoEventos
extends RefCounted

const PRECO_COME_COME := 2107
const GORJETA_COME_COME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COME_COME)
	comprada = true

static func gorjeta_come_come() -> int:
	return GORJETA_COME_COME if comprada else 0
