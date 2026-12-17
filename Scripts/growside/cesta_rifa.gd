extends RefCounted
class_name CestaDaRifa

## Fatia 772: cada visita rende +R$11
## a cesta cheia de quitutes que virava o premio principal da rifa

const PRECO_CESTA := 1174
const GORJETA_CESTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CESTA):
		return false
	comprada = true
	return true

static func gorjeta_cesta() -> int:
	if comprada:
		return GORJETA_CESTA
	return 0
