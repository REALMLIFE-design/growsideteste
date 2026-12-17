class_name FaiscaDoVip
extends RefCounted

const PRECO_FAISCA := 1954
const GORJETA_FAISCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAISCA)
	comprada = true

static func gorjeta_faisca() -> int:
	return GORJETA_FAISCA if comprada else 0
