class_name PrensaDeErvasDoQuintal
extends RefCounted

## Fatia 3858: Prensa de Ervas do Quintal, A prensa de ervas do quintal espremia as folhas da dona..

const PRECO_ERVAS_QUINTAL := 9521
const GORJETA_ERVAS_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS_QUINTAL)
	comprada = true

static func gorjeta_ervas_quintal() -> int:
	return GORJETA_ERVAS_QUINTAL if comprada else 0
