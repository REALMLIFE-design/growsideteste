class_name ForquilhaDeLinhoDoQuintal
extends RefCounted

## Fatia 4063: Forquilha de Linho do Quintal, A forquilha de linho do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_LINHO := 9726
const GORJETA_FORQUILHA_LINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_LINHO)
	comprada = true

static func gorjeta_forquilha_linho() -> int:
	return GORJETA_FORQUILHA_LINHO if comprada else 0
