class_name CumbucaDoPonto
extends RefCounted

## Fatia 2422: A cumbuca de barro que so sai da mesa do ponto em jogo de cartas valendo risada, nunca valendo grana.

const PRECO_cumbuca := 6115
const GORJETA_cumbuca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cumbuca)
	comprada = true

static func gorjeta_cumbuca() -> int:
	return GORJETA_cumbuca if comprada else 0
