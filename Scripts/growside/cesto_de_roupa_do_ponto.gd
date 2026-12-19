class_name CestoDeRoupaDoPonto
extends RefCounted

## Fatia 3495: Cesto de roupa, o cesto de roupa no ponto guardava a roupa suja da visita e lavava na maquina.

const PRECO_ROPA := 9158
const GORJETA_ROPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROPA)
	comprada = true

static func gorjeta_ropa() -> int:
	return GORJETA_ROPA if comprada else 0
