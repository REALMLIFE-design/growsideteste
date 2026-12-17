class_name CharruaDaSede
extends RefCounted

const PRECO_CHARRUA := 1777
const GORJETA_CHARRUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHARRUA)
	comprada = true

static func gorjeta_charrua() -> int:
	return GORJETA_CHARRUA if comprada else 0