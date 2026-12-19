class_name EspelhoDoBar
extends RefCounted

## Fatia 1278: o espelho grande atrás do balcão do bar devolvia o sorriso de quem tomava a primeira e a visita se olhava arrumava o cabelo e pedia mais uma e cada visita rendia prata

const PRECO_ESPELHO := 2683
const GORJETA_ESPELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPELHO)
	comprada = true

static func gorjeta_espelho() -> int:
	return GORJETA_ESPELHO if comprada else 0
