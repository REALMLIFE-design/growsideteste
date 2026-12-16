class_name LenhaDoChefao
extends RefCounted

const PRECO_LENHA := 1570
const GORJETA_LENHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LENHA)
	comprada = true

static func gorjeta_lenha() -> int:
	return GORJETA_LENHA if comprada else 0
