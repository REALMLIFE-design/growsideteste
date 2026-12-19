class_name HortaDeCanteiroDoQuintal
extends RefCounted

## Fatia 2536: A horta de canteiro do quintal, de tabua dividida, com couve, cebolinha e a paciência de quem rega todo dia.

const PRECO_hortcante := 6457
const GORJETA_hortcante := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_hortcante)
	comprada = true

static func gorjeta_hortcante() -> int:
	return GORJETA_hortcante if comprada else 0
