class_name RapaduraDoChefao
extends RefCounted

const PRECO_RAPADURA := 2401
const GORJETA_RAPADURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RAPADURA)
	comprada = true

static func gorjeta_chefao() -> int:
	return GORJETA_RAPADURA if comprada else 0
