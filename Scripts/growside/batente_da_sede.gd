class_name BatenteDaSede
extends RefCounted

const PRECO_BATENTE := 1855
const GORJETA_BATENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BATENTE)
	comprada = true

static func gorjeta_batente() -> int:
	return GORJETA_BATENTE if comprada else 0
