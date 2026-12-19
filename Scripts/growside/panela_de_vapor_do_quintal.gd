class_name PanelaDeVaporDoQuintal
extends RefCounted

## Fatia 3818: Panela de Vapor do Quintal, A panela de vapor do quintal cozinhava os legumes da visita no vapor..

const PRECO_VAPOR := 9481
const GORJETA_VAPOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VAPOR)
	comprada = true

static func gorjeta_vapor() -> int:
	return GORJETA_VAPOR if comprada else 0
