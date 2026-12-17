class_name BalaoMulticoloridoDaRifa
extends RefCounted

const PRECO_BALAO_MULTICOLORIDO := 2287
const GORJETA_BALAO_MULTICOLORIDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALAO_MULTICOLORIDO)
	comprada = true

static func gorjeta_balao_multicolorido() -> int:
	return GORJETA_BALAO_MULTICOLORIDO if comprada else 0
