class_name SamburaDoPonto
extends RefCounted

const PRECO_SAMBURA := 2443
const GORJETA_SAMBURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SAMBURA)
	comprada = true

static func gorjeta_ponto() -> int:
	return GORJETA_SAMBURA if comprada else 0
