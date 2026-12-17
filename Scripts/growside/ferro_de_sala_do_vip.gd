class_name FerroDeSalaDoVip
extends RefCounted

const PRECO_FERRO_DE_SALA := 2281
const GORJETA_FERRO_DE_SALA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRO_DE_SALA)
	comprada = true

static func gorjeta_ferro_de_sala() -> int:
	return GORJETA_FERRO_DE_SALA if comprada else 0
