class_name BuleDoSeguro
extends RefCounted

const PRECO_BULE := 1831
const GORJETA_BULE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BULE)
	comprada = true

static func gorjeta_bule() -> int:
	return GORJETA_BULE if comprada else 0
