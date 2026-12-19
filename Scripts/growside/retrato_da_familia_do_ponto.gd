class_name RetratoDaFamiliaDoPonto
extends RefCounted

## Fatia 3456: Retrato da familia, o retrato da familia no ponto exponha a foto da casa e guarda a memoria.

const PRECO_RETRATO := 9119
const GORJETA_RETRATO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RETRATO)
	comprada = true

static func gorjeta_retrato() -> int:
	return GORJETA_RETRATO if comprada else 0
