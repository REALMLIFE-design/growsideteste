class_name LetraDeFormaDaPlaca
extends RefCounted

const PRECO_LETRA_DE_FORMA := 2092
const GORJETA_LETRA_DE_FORMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LETRA_DE_FORMA)
	comprada = true

static func gorjeta_letra_de_forma() -> int:
	return GORJETA_LETRA_DE_FORMA if comprada else 0
