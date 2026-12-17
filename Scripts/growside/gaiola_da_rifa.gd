class_name GaiolaDaRifa
extends RefCounted

const PRECO_GAIOLA := 2074
const GORJETA_GAIOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAIOLA)
	comprada = true

static func gorjeta_gaiola() -> int:
	return GORJETA_GAIOLA if comprada else 0
