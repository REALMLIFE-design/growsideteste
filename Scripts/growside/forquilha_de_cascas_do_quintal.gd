class_name ForquilhaDeCascasDoQuintal
extends RefCounted

## Fatia 3963: Forquilha de Cascas do Quintal, A forquilha de cascas do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_CASCAS := 9626
const GORJETA_FORQUILHA_CASCAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_CASCAS)
	comprada = true

static func gorjeta_forquilha_cascas() -> int:
	return GORJETA_FORQUILHA_CASCAS if comprada else 0
