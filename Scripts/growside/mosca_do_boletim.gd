class_name MoscaDoBoletim
extends RefCounted

const PRECO_MOSCA := 1897
const GORJETA_MOSCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOSCA)
	comprada = true

static func gorjeta_mosca() -> int:
	return GORJETA_MOSCA if comprada else 0
