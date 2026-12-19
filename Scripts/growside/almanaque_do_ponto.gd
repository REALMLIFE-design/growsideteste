class_name AlmanaqueDoPonto
extends RefCounted

## Fatia 2497: O almanaque encostado no balcao do ponto, que decide dia de plantar, de pescar e de nao abrir a porta cedo demais.

const PRECO_almanaque := 6340
const GORJETA_almanaque := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_almanaque)
	comprada = true

static func gorjeta_almanaque() -> int:
	return GORJETA_almanaque if comprada else 0
