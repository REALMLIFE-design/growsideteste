class_name SerenoDaRifa
extends RefCounted

const PRECO_SERENO := 1567
const GORJETA_SERENO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SERENO)
	comprada = true

static func gorjeta_sereno() -> int:
	return GORJETA_SERENO if comprada else 0
