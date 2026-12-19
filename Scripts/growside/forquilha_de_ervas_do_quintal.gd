class_name ForquilhaDeErvasDoQuintal
extends RefCounted

## Fatia 3933: Forquilha de Ervas do Quintal, A forquilha de ervas do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_ERVAS := 9596
const GORJETA_FORQUILHA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_ERVAS)
	comprada = true

static func gorjeta_forquilha_ervas() -> int:
	return GORJETA_FORQUILHA_ERVAS if comprada else 0
