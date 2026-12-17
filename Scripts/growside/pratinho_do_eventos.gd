class_name PratinhoDoEventos
extends RefCounted

const PRECO_PRATINHO := 2434
const GORJETA_PRATINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHO)
	comprada = true

static func gorjeta_eventos() -> int:
	return GORJETA_PRATINHO if comprada else 0
