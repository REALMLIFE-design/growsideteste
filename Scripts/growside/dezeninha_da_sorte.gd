class_name DezeninhaDaSorte
extends RefCounted

const PRECO_DEZENINHA := 2428
const GORJETA_DEZENINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DEZENINHA)
	comprada = true

static func gorjeta_sorte() -> int:
	return GORJETA_DEZENINHA if comprada else 0
