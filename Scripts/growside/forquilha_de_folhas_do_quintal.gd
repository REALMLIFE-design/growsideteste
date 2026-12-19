class_name ForquilhaDeFolhasDoQuintal
extends RefCounted

## Fatia 3943: Forquilha de Folhas do Quintal, A forquilha de folhas do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_FOLHAS := 9606
const GORJETA_FORQUILHA_FOLHAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_FOLHAS)
	comprada = true

static func gorjeta_forquilha_folhas() -> int:
	return GORJETA_FORQUILHA_FOLHAS if comprada else 0
