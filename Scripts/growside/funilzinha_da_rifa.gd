class_name FunilzinhaDaRifa
extends RefCounted

const PRECO_FUNILZINHA := 2476
const GORJETA_FUNILZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILZINHA)
	comprada = true

static func gorjeta_rifa() -> int:
	return GORJETA_FUNILZINHA if comprada else 0
