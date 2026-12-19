class_name PoteDeGeladoDoPonto
extends RefCounted

## Fatia 3567: Pote de Gelado do Ponto, O pote de gelado do ponto de venda servia gelado ate o ultimo cliente da noite..

const PRECO_GELADO := 9230
const GORJETA_GELADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADO)
	comprada = true

static func gorjeta_gelado() -> int:
	return GORJETA_GELADO if comprada else 0
