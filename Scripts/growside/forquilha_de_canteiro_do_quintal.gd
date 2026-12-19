class_name ForquilhaDeCanteiroDoQuintal
extends RefCounted

## Fatia 3893: Forquilha de Canteiro do Quintal, A forquilha de canteiro do quintal revolvia a terra da dona..

const PRECO_FORQUILHA_CANTEIRO := 9556
const GORJETA_FORQUILHA_CANTEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_CANTEIRO)
	comprada = true

static func gorjeta_forquilha_canteiro() -> int:
	return GORJETA_FORQUILHA_CANTEIRO if comprada else 0
