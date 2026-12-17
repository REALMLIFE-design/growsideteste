class_name FunaDoEventos
extends RefCounted

const PRECO_FUNA := 2323
const GORJETA_FUNA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNA)
	comprada = true

static func gorjeta_funa() -> int:
	return GORJETA_FUNA if comprada else 0
