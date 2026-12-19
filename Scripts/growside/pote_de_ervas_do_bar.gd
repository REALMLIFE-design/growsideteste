class_name PoteDeErvasDoBar
extends RefCounted

## Fatia 3564: Pote de ervas, o pote de ervas no bar guardava as ervas do cha e perfumava a roda.

const PRECO_ERVAS := 9227
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
