class_name FunilinhoDaAdega
extends RefCounted

const PRECO_FUNILINHO := 2206
const GORJETA_FUNILINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILINHO)
	comprada = true

static func gorjeta_funilinho() -> int:
	return GORJETA_FUNILINHO if comprada else 0
