class_name PeneiraDeCafeDoQuintal
extends RefCounted

## Fatia 2531: A peneira de cafe do quintal, de armação de madeira, que separa o bom do vento e guarda o cheiro da colheita.

const PRECO_pencafe := 6442
const GORJETA_pencafe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pencafe)
	comprada = true

static func gorjeta_pencafe() -> int:
	return GORJETA_pencafe if comprada else 0
