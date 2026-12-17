class_name PescocoDeCisneDoSeguro
extends RefCounted

const PRECO_PESCOCO_DE_CISNE := 2314
const GORJETA_PESCOCO_DE_CISNE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESCOCO_DE_CISNE)
	comprada = true

static func gorjeta_pescoco_de_cisne() -> int:
	return GORJETA_PESCOCO_DE_CISNE if comprada else 0
