class_name LustrinhaDoVip
extends RefCounted

const PRECO_LUSTRINHA := 2431
const GORJETA_LUSTRINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUSTRINHA)
	comprada = true

static func gorjeta_vip() -> int:
	return GORJETA_LUSTRINHA if comprada else 0
