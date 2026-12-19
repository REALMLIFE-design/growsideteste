class_name PanelaDeArrozDoBar
extends RefCounted

## Fatia 3465: Panela de arroz, a panela de arroz no bar cozinhava o arroz da roda e cheirava almoco de domingo.

const PRECO_ARROZ := 9128
const GORJETA_ARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROZ)
	comprada = true

static func gorjeta_arroz() -> int:
	return GORJETA_ARROZ if comprada else 0
