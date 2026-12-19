class_name EspelhoRedondoDoPonto
extends RefCounted

## Fatia 1877: o espelho redondo do ponto ficava atrás do caixa mostrando a rua inteira e a visita que se olhava no espelho redondo do ponto conferia o penteado antes de pagar e cada visita rendia prata

const PRECO_espelhorredondo := 4480
const GORJETA_espelhorredondo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espelhorredondo)
	comprada = true

static func gorjeta_espelhorredondo() -> int:
	return GORJETA_espelhorredondo if comprada else 0
