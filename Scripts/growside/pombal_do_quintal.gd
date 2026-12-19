class_name PombalDoQuintal
extends RefCounted

## Fatia 2456: O pombal de telha no alto do quintal, que o vovo subia de escada todo domingo e os pombos ja esperam na cumeeira.

const PRECO_pombal := 6217
const GORJETA_pombal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pombal)
	comprada = true

static func gorjeta_pombal() -> int:
	return GORJETA_pombal if comprada else 0
