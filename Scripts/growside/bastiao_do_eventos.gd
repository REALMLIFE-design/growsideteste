class_name BastiaoDoEventos
extends RefCounted

const PRECO_BASTIAO := 1957
const GORJETA_BASTIAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BASTIAO)
	comprada = true

static func gorjeta_bastiao() -> int:
	return GORJETA_BASTIAO if comprada else 0
