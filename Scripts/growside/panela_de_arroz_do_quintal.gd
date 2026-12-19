class_name PanelaDeArrozDoQuintal
extends RefCounted

## Fatia 3698: Panela de Arroz do Quintal, A panela de arroz do quintal cozinhava o arroz da visita no almoco de domingo..

const PRECO_ARROZ := 9361
const GORJETA_ARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROZ)
	comprada = true

static func gorjeta_arroz() -> int:
	return GORJETA_ARROZ if comprada else 0
