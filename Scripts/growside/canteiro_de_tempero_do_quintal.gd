class_name CanteiroDeTemperoDoQuintal
extends RefCounted

## Fatia 1601: o canteiro de tempero do quintal cheirava a cebolinha do cozido da tarde e a visita que apanhava o tempero levava o cheiro pro almoço e cada visita rendia prata

const PRECO_canteiro := 3652
const GORJETA_canteiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiro)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_canteiro if comprada else 0
