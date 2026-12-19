class_name ForquilhaDeSementesDoQuintal
extends RefCounted

## Fatia 3973: Forquilha de Sementes do Quintal, A forquilha de sementes do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_SEMENTES := 9636
const GORJETA_FORQUILHA_SEMENTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_SEMENTES)
	comprada = true

static func gorjeta_forquilha_sementes() -> int:
	return GORJETA_FORQUILHA_SEMENTES if comprada else 0
