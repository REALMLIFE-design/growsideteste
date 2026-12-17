class_name TarjaDoSeguro
extends RefCounted

const PRECO_TARJA := 2464
const GORJETA_TARJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TARJA)
	comprada = true

static func gorjeta_seguro() -> int:
	return GORJETA_TARJA if comprada else 0
