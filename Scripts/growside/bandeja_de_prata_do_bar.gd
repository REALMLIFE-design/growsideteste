class_name BandejaDePrataDoBar
extends RefCounted

## Fatia 2343: bandeja de prata servia a rodada com classe e cada visita rendia prata

const PRECO_BANDEJAPRA := 5878
const GORJETA_BANDEJAPRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJAPRA)
	comprada = true

static func gorjeta_bandejapra() -> int:
	return GORJETA_BANDEJAPRA if comprada else 0
