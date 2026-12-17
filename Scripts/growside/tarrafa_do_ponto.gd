class_name TarrafaDoPonto
extends RefCounted

const PRECO_TARRAFA := 1693
const GORJETA_TARRAFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TARRAFA)
	comprada = true

static func gorjeta_tarrafa() -> int:
	return GORJETA_TARRAFA if comprada else 0
