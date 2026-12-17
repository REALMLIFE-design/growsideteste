class_name VidroDeRelogioDoOleo
extends RefCounted

const PRECO_VIDRO_DE_RELOGIO := 2461
const GORJETA_VIDRO_DE_RELOGIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIDRO_DE_RELOGIO)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_VIDRO_DE_RELOGIO if comprada else 0
