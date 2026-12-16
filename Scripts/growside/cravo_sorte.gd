extends RefCounted
class_name CravoDaSorte

## Fatia 717: cada visita rende +R$11
## o cravo que ficava no peito na hora da aposta

const PRECO_CRAVO := 1009
const GORJETA_CRAVO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CRAVO):
		return false
	comprada = true
	return true

static func gorjeta_cravo() -> int:
	if comprada:
		return GORJETA_CRAVO
	return 0
