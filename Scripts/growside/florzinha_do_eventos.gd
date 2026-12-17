class_name FlorzinhaDoEventos
extends RefCounted

const PRECO_FLORZINHA := 2395
const GORJETA_FLORZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLORZINHA)
	comprada = true

static func gorjeta_eventos() -> int:
	return GORJETA_FLORZINHA if comprada else 0
