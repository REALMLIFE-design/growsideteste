class_name TampaDaPanelaDoBar
extends RefCounted

## Fatia 2623: tampa de panela que serve de tampa de copo no balcao

const PRECO_TAMPAPANELA := 6718
const GORJETA_TAMPAPANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAPANELA)
	comprada = true

static func gorjeta_tampapanela() -> int:
	return GORJETA_TAMPAPANELA if comprada else 0
