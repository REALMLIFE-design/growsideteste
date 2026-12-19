class_name ForquilhaDoQuintal
extends RefCounted

## Fatia 3702: Forquilha do Quintal, A forquilha do quintal revolvia a terra do canteiro com cuidado..

const PRECO_CAVA := 9365
const GORJETA_CAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVA)
	comprada = true

static func gorjeta_cava() -> int:
	return GORJETA_CAVA if comprada else 0
