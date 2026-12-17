class_name BandeijinhaDoEventos
extends RefCounted

const PRECO_BANDEIJINHA := 2473
const GORJETA_BANDEIJINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEIJINHA)
	comprada = true

static func gorjeta_eventos() -> int:
	return GORJETA_BANDEIJINHA if comprada else 0
