class_name ForquilhaDeTrigoDoQuintal
extends RefCounted

## Fatia 4023: Forquilha de Trigo do Quintal, A forquilha de trigo do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_TRIGO := 9686
const GORJETA_FORQUILHA_TRIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_TRIGO)
	comprada = true

static func gorjeta_forquilha_trigo() -> int:
	return GORJETA_FORQUILHA_TRIGO if comprada else 0
