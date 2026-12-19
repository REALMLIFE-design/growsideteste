class_name SacolaDeFeiraDoPonto
extends RefCounted

## Fatia 3473: Sacola de feira, a sacola de feira no ponto carregava a compra da vila e voltava cheia de recado.

const PRECO_FEIRA := 9136
const GORJETA_FEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIRA)
	comprada = true

static func gorjeta_feira() -> int:
	return GORJETA_FEIRA if comprada else 0
