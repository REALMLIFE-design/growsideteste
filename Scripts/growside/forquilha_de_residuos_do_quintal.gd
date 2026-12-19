class_name ForquilhaDeResiduosDoQuintal
extends RefCounted

## Fatia 3993: Forquilha de Residuos do Quintal, A forquilha de residuos do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_RESIDUOS := 9656
const GORJETA_FORQUILHA_RESIDUOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_RESIDUOS)
	comprada = true

static func gorjeta_forquilha_residuos() -> int:
	return GORJETA_FORQUILHA_RESIDUOS if comprada else 0
