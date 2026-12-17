class_name GamelaoDoBoletim
extends RefCounted

const PRECO_GAMELAO := 2530
const GORJETA_GAMELAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAO)
	comprada = true

static func gorjeta_boletim() -> int:
	return GORJETA_GAMELAO if comprada else 0
