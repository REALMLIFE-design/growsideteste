class_name ManilhaDoQuintal
extends RefCounted

const PRECO_MANILHA := 1813
const GORJETA_MANILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANILHA)
	comprada = true

static func gorjeta_manilha() -> int:
	return GORJETA_MANILHA if comprada else 0
