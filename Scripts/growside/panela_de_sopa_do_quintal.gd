class_name PanelaDeSopaDoQuintal
extends RefCounted

## Fatia 3718: Panela de Sopa do Quintal, A panela de sopa do quintal fervia a sopa da visita no fim da tarde..

const PRECO_SOPA := 9381
const GORJETA_SOPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOPA)
	comprada = true

static func gorjeta_sopa() -> int:
	return GORJETA_SOPA if comprada else 0
