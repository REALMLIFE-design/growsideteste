class_name PoteDeGeladoDoBar
extends RefCounted

## Fatia 3547: Pote de gelado, o pote de gelado no bar guardava o sorvete da roda e refrescava a visita.

const PRECO_GELADO := 9210
const GORJETA_GELADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADO)
	comprada = true

static func gorjeta_gelado() -> int:
	return GORJETA_GELADO if comprada else 0
