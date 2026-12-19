class_name ForquilhaDeRaizesDoQuintal
extends RefCounted

## Fatia 3953: Forquilha de Raizes do Quintal, A forquilha de raizes do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_RAIZES := 9616
const GORJETA_FORQUILHA_RAIZES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_RAIZES)
	comprada = true

static func gorjeta_forquilha_raizes() -> int:
	return GORJETA_FORQUILHA_RAIZES if comprada else 0
