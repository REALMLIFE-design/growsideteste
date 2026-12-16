extends RefCounted
class_name FavaDaSorte

## Fatia 756: cada visita rende +R$11
## a fava que vinha dentro do bolo e ganhava o ano todo

const PRECO_FAVA := 1126
const GORJETA_FAVA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAVA):
		return false
	comprada = true
	return true

static func gorjeta_fava() -> int:
	if comprada:
		return GORJETA_FAVA
	return 0
