class_name PanelaoDoQuintal
extends RefCounted

## Fatia 3808: Panelao do Quintal, O panelao do quintal cozinhava a comida da roda de sabado..

const PRECO_COZINHA := 9471
const GORJETA_COZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZINHA)
	comprada = true

static func gorjeta_cozinha() -> int:
	return GORJETA_COZINHA if comprada else 0
