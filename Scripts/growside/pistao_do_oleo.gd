class_name PistaoDoOleo
extends RefCounted

const PRECO_PISTAO := 2134
const GORJETA_PISTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PISTAO)
	comprada = true

static func gorjeta_pistao() -> int:
	return GORJETA_PISTAO if comprada else 0
