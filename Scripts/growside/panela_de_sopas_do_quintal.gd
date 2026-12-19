class_name PanelaDeSopasDoQuintal
extends RefCounted

## Fatia 3493: Panela de sopas, a panela de sopas no quintal fervia a sopa da tarde e aquecia a casa.

const PRECO_SOPAS := 9156
const GORJETA_SOPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOPAS)
	comprada = true

static func gorjeta_sopas() -> int:
	return GORJETA_SOPAS if comprada else 0
