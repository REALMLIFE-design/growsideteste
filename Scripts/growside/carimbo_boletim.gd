extends RefCounted
class_name CarimboDoBoletim

## Fatia 777: cada visita rende +R$11
## o carimbo que selava o fiado pago e ninguem discutia mais

const PRECO_CARIMBO := 1189
const GORJETA_CARIMBO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARIMBO):
		return false
	comprada = true
	return true

static func gorjeta_carimbo() -> int:
	if comprada:
		return GORJETA_CARIMBO
	return 0
