class_name PalitoDeFrenteDaSorte
extends RefCounted

const PRECO_PALITO_DE_FRENTE := 2356
const GORJETA_PALITO_DE_FRENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALITO_DE_FRENTE)
	comprada = true

static func gorjeta_palito_de_frente() -> int:
	return GORJETA_PALITO_DE_FRENTE if comprada else 0
