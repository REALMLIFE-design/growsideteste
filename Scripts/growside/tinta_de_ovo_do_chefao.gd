class_name TintaDeOvoDoChefao
extends RefCounted

const PRECO_TINTA_DE_OVO := 2518
const GORJETA_TINTA_DE_OVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TINTA_DE_OVO)
	comprada = true

static func gorjeta_chefao() -> int:
	return GORJETA_TINTA_DE_OVO if comprada else 0
