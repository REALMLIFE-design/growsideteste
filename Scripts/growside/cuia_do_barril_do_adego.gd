class_name CuiaDoBarrilDoAdego
extends RefCounted

## Fatia 2890: a cuia do barril do adego de lapacho polido pescava a agua fresca do barril do fundo e a visita que bebia da cuia do barril lavava a goela do po da estrada e cada visita rendia prata

const PRECO_CUIABARRIL := 7519
const GORJETA_CUIABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUIABARRIL)
	comprada = true

static func gorjeta_cuiabarril() -> int:
	return GORJETA_CUIABARRIL if comprada else 0
