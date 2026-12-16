class_name BirutaDaSede
extends RefCounted

const PRECO_BIRUTA := 1579
const GORJETA_BIRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BIRUTA)
	comprada = true

static func gorjeta_biruta() -> int:
	return GORJETA_BIRUTA if comprada else 0
