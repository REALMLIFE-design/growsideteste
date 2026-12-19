class_name CoadorDeErvasDoBar
extends RefCounted

## Fatia 3897: Coador de Ervas do Bar, O coador de ervas do bar preparava infusoes para a visita..

const PRECO_ERVAS_BAR := 9560
const GORJETA_ERVAS_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS_BAR)
	comprada = true

static func gorjeta_ervas_bar() -> int:
	return GORJETA_ERVAS_BAR if comprada else 0
