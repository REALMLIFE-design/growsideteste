extends RefCounted
class_name CartaDaSorte

## Fatia 691: cada visita rende +R$11
## a carta que virava o jogo na ultima mao

const PRECO_CARTA := 931
const GORJETA_CARTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTA):
		return false
	comprada = true
	return true

static func gorjeta_carta() -> int:
	if comprada:
		return GORJETA_CARTA
	return 0
