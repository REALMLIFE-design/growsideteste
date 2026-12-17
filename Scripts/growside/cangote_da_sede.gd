extends RefCounted
class_name CangoteDaSede

## Fatia 816: cada visita rende +R$11
## o cangote de pano molhado que aliviava o calor na fila da sede

const PRECO_CANGOTE := 1306
const GORJETA_CANGOTE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANGOTE):
		return false
	comprada = true
	return true

static func gorjeta_cangote() -> int:
	if comprada:
		return GORJETA_CANGOTE
	return 0
