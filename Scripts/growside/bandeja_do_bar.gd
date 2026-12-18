class_name BandejaDoBar
extends RefCounted

## Fatia 1483: a bandeja de flanela no braço do garçom do bar equilibrava a rodada inteira e a visita que via a bandeja chegar já arrumava o espaço na mesa e cada visita rendia prata

const PRECO_bandeja := 3298
const GORJETA_bandeja := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandeja)
	comprada = true

static func gorjeta_bandeja() -> int:
	return GORJETA_bandeja if comprada else 0
