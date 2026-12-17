class_name PandeiretaDoEventos
extends RefCounted

const PRECO_PANDEIRETA := 2254
const GORJETA_PANDEIRETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANDEIRETA)
	comprada = true

static func gorjeta_pandeireta() -> int:
	return GORJETA_PANDEIRETA if comprada else 0
