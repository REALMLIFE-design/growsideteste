class_name GargaloDoGarrafaoDoAdego
extends RefCounted

## Fatia 3400: O gargalo estreito do garrafao, por onde passa o vinho de casa e a conversa demorada do adego.

const PRECO_GARGALOGARRAFAO := 9049
const GORJETA_GARGALOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARGALOGARRAFAO)
	comprada = true

static func gorjeta_gargalogarrafao() -> int:
	return GORJETA_GARGALOGARRAFAO if comprada else 0
