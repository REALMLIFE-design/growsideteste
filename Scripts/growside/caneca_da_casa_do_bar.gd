class_name CanecaDaCasaDoBar
extends RefCounted

## Fatia 2233: caneca da casa que virou lenda na roda e cada visita rendia prata

const PRECO_CANECACASA := 5548
const GORJETA_CANECACASA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECACASA)
	comprada = true

static func gorjeta_canecacasa() -> int:
	return GORJETA_CANECACASA if comprada else 0
