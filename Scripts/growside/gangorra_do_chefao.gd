class_name GangorraDoChefao
extends RefCounted

const PRECO_GANGORRA := 2440
const GORJETA_GANGORRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANGORRA)
	comprada = true

static func gorjeta_chefao() -> int:
	return GORJETA_GANGORRA if comprada else 0
