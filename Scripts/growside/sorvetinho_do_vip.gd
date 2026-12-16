extends RefCounted
class_name SorvetinhoDoVip

## Fatia 796: cada visita rende +R$11
## o sorvetinho que a casa oferecia pro cliente VIP no calor

const PRECO_SORVETINHO := 1246
const GORJETA_SORVETINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SORVETINHO):
		return false
	comprada = true
	return true

static func gorjeta_sorvetinho() -> int:
	if comprada:
		return GORJETA_SORVETINHO
	return 0
