extends RefCounted
class_name PataDaSorte

## Fatia 511: a pata de coelho de plástico pendurada no
## celular de jogar moeda, comprada por R$391: cada coroa
## que deu errado com a pata na mão rende +R$11 do consolo
## do azar que quase virou.

const PRECO_PATA := 391
const GORJETA_PATA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PATA):
		return false
	comprado = true
	return true

static func gorjeta_pata() -> int:
	if comprado:
		return GORJETA_PATA
	return 0
