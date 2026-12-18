class_name QuadroDeRecordeDoBar
extends RefCounted

## Fatia 1298: o quadro de giz com os recordes do fliperama do bar despertava rivalidade boa e a visita jogava mais uma ficha pra subir no quadro e cada visita rendia prata

const PRECO_RECORDE := 2743
const GORJETA_RECORDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECORDE)
	comprada = true

static func gorjeta_recorde() -> int:
	return GORJETA_RECORDE if comprada else 0
