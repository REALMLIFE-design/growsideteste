class_name EspelhoDaRodadaDoBar
extends RefCounted

## Fatia 1353: o espelho atrasado atrás do balcão do bar devolvia a cara da rodada inteira e a visita que se olhava nele somava mais um na conta da alegria e cada visita rendia prata

const PRECO_ESPELHORODADA := 2908
const GORJETA_ESPELHORODADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPELHORODADA)
	comprada = true

static func gorjeta_espelhorodada() -> int:
	return GORJETA_ESPELHORODADA if comprada else 0
