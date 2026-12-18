class_name ColorauDoCaldoDoBar
extends RefCounted

## Fatia 3273: colherada de colorau que dá a cor do caldo do tio

const PRECO_COLORAUCALDO := 8668
const GORJETA_COLORAUCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLORAUCALDO)
	comprada = true

static func gorjeta_coloraucaldo() -> int:
	return GORJETA_COLORAUCALDO if comprada else 0
