class_name BerranteDaSorte
extends RefCounted

const PRECO_BERRANTE := 1756
const GORJETA_BERRANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BERRANTE)
	comprada = true

static func gorjeta_berrante() -> int:
	return GORJETA_BERRANTE if comprada else 0
