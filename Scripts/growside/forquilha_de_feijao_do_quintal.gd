class_name ForquilhaDeFeijaoDoQuintal
extends RefCounted

## Fatia 4033: Forquilha de Feijao do Quintal, A forquilha de feijao do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_FEIJAO := 9696
const GORJETA_FORQUILHA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_FEIJAO)
	comprada = true

static func gorjeta_forquilha_feijao() -> int:
	return GORJETA_FORQUILHA_FEIJAO if comprada else 0
