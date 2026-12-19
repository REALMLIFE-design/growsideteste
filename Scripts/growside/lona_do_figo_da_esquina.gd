class_name LonaDoFigoDaEsquina
extends RefCounted

## Fatia 3284: lona azul que estica na frente do balcão do figo quando chove

const PRECO_LONAFIGO := 8701
const GORJETA_LONAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LONAFIGO)
	comprada = true

static func gorjeta_lonafigo() -> int:
	return GORJETA_LONAFIGO if comprada else 0
