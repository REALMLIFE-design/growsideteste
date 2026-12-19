class_name ForquilhaDeArrozDoQuintal
extends RefCounted

## Fatia 4043: Forquilha de Arroz do Quintal, A forquilha de arroz do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_ARROZ := 9706
const GORJETA_FORQUILHA_ARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_ARROZ)
	comprada = true

static func gorjeta_forquilha_arroz() -> int:
	return GORJETA_FORQUILHA_ARROZ if comprada else 0
