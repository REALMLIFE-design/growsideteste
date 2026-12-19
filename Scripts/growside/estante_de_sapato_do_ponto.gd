class_name EstanteDeSapatoDoPonto
extends RefCounted

## Fatia 1577: a estante de sapato do ponto expunha a novidade da semana em pé de vitrine e a visita que provava o sapato da estante saía com a caixa na mão e cada visita rendia prata

const PRECO_sapato := 3580
const GORJETA_sapato := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sapato)
	comprada = true

static func gorjeta_sapato() -> int:
	return GORJETA_sapato if comprada else 0
