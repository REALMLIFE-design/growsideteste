extends RefCounted
class_name CarambolaDaSorte

## Fatia 874: cada visita rende +R$11
## a carambola que o apontador riscava no caderno da sorte

const PRECO_CARAMBOLA := 1480
const GORJETA_CARAMBOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARAMBOLA):
		return false
	comprada = true
	return true

static func gorjeta_carambola() -> int:
	if comprada:
		return GORJETA_CARAMBOLA
	return 0
