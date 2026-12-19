class_name PanelaDoAnguDoQuintal
extends RefCounted

## Fatia 3418: Panela do angu, a panela de angu no quintal cozinhava o almoco da vila e cheirava canela.

const PRECO_PANELAANGU := 9081
const GORJETA_PANELAANGU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANELAANGU)
	comprada = true

static func gorjeta_panelaangu() -> int:
	return GORJETA_PANELAANGU if comprada else 0
