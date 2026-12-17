class_name FachoDoEventos
extends RefCounted

const PRECO_FACHO := 1996
const GORJETA_FACHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FACHO)
	comprada = true

static func gorjeta_facho() -> int:
	return GORJETA_FACHO if comprada else 0
