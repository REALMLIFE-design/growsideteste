class_name CubaDoBarrilDoAdego
extends RefCounted

## Fatia 3240: cuba de lata que recolhe a primeira gelada que sai com borra

const PRECO_CUBABARRIL := 8569
const GORJETA_CUBABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUBABARRIL)
	comprada = true

static func gorjeta_cubabarril() -> int:
	return GORJETA_CUBABARRIL if comprada else 0
