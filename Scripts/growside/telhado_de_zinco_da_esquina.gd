class_name TelhadoDeZincoDaEsquina
extends RefCounted

## Fatia 2339: telhado de zinco tocava na chuva e cada visita rendia prata

const PRECO_TELHAZINC := 5866
const GORJETA_TELHAZINC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TELHAZINC)
	comprada = true

static func gorjeta_telhazinc() -> int:
	return GORJETA_TELHAZINC if comprada else 0
