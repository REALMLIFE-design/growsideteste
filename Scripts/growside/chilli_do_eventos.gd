class_name ChilliDoEventos
extends RefCounted

const PRECO_CHILLI := 1684
const GORJETA_CHILLI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHILLI)
	comprada = true

static func gorjeta_chilli() -> int:
	return GORJETA_CHILLI if comprada else 0
