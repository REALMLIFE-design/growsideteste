class_name PoteDeGeladoDoQuintal
extends RefCounted

## Fatia 3557: Pote de gelado, o pote de gelado no quintal guardava o sorvete da casa e refrescava a visita.

const PRECO_GELADO := 9220
const GORJETA_GELADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADO)
	comprada = true

static func gorjeta_gelado() -> int:
	return GORJETA_GELADO if comprada else 0
