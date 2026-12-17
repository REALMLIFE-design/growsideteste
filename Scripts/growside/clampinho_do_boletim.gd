class_name ClampinhoDoBoletim
extends RefCounted

const PRECO_CLAMPINHO := 2203
const GORJETA_CLAMPINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLAMPINHO)
	comprada = true

static func gorjeta_clampinho() -> int:
	return GORJETA_CLAMPINHO if comprada else 0
