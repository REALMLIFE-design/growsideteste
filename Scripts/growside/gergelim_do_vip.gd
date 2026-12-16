class_name GergelimDoVip
extends RefCounted

const PRECO_GERGELIM := 1600
const GORJETA_GERGELIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GERGELIM)
	comprada = true

static func gorjeta_gergelim() -> int:
	return GORJETA_GERGELIM if comprada else 0
