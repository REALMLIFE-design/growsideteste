class_name CinzeiroDaMesaDoBar
extends RefCounted

## Fatia 1458: o cinzeiro de vidro da mesa do bar marcava a rodada dos antigos e a visita que sentava no acento de sempre batia a brisa no cinzeiro antes de falar e cada visita rendia prata

const PRECO_cinzeiro := 3223
const GORJETA_cinzeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cinzeiro)
	comprada = true

static func gorjeta_cinzeiro() -> int:
	return GORJETA_cinzeiro if comprada else 0
