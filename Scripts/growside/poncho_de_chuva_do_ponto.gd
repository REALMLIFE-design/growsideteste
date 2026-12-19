class_name PonchoDeChuvaDoPonto
extends RefCounted

## Fatia 3489: Poncho de chuva, o poncho de chuva no ponto protegia a visita da chuva e secava no varal.

const PRECO_PONCHO := 9152
const GORJETA_PONCHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PONCHO)
	comprada = true

static func gorjeta_poncho() -> int:
	return GORJETA_PONCHO if comprada else 0
