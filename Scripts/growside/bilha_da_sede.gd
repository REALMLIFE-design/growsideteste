class_name BilhaDaSede
extends RefCounted

const PRECO_BILHA := 1738
const GORJETA_BILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHA)
	comprada = true

static func gorjeta_bilha() -> int:
	return GORJETA_BILHA if comprada else 0
