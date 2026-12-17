class_name PistolaDaAdega
extends RefCounted

const PRECO_PISTOLA := 1744
const GORJETA_PISTOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PISTOLA)
	comprada = true

static func gorjeta_pistola() -> int:
	return GORJETA_PISTOLA if comprada else 0
