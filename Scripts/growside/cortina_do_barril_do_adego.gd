class_name CortinaDoBarrilDoAdego
extends RefCounted

## Fatia 3170: paninho que cobre a torneira do barril do poeira

const PRECO_CORTINABARRIL := 8359
const GORJETA_CORTINABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINABARRIL)
	comprada = true

static func gorjeta_cortinabarril() -> int:
	return GORJETA_CORTINABARRIL if comprada else 0
