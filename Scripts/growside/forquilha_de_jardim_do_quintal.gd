class_name ForquilhaDeJardimDoQuintal
extends RefCounted

## Fatia 3873: Forquilha de Jardim do Quintal, A forquilha de jardim do quintal revolvia a terra dos canteiros..

const PRECO_FORQUILHA := 9536
const GORJETA_FORQUILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA)
	comprada = true

static func gorjeta_forquilha() -> int:
	return GORJETA_FORQUILHA if comprada else 0
