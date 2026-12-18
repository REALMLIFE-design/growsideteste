class_name BolachaDoBar
extends RefCounted

## Fatia 2688: a bolacha do bar na lata amassada, petisco de cortesia que acompanhava a primeira dose da tarde

const PRECO_BOLACHA := 6913
const GORJETA_BOLACHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLACHA)
	comprada = true

static func gorjeta_bolacha() -> int:
	return GORJETA_BOLACHA if comprada else 0
