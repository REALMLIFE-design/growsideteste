class_name BreuDaSorte
extends RefCounted

const PRECO_BREU := 1558
const GORJETA_BREU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BREU)
	comprada = true

static func gorjeta_breu() -> int:
	return GORJETA_BREU if comprada else 0
