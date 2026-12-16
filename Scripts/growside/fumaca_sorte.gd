extends RefCounted
class_name FumacaDaSorte

## Fatia 678: cada visita rende +R$11
## a fumaca que sumia com a aposta ruim

const PRECO_FUMACA := 892
const GORJETA_FUMACA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FUMACA):
		return false
	comprada = true
	return true

static func gorjeta_fumaca() -> int:
	if comprada:
		return GORJETA_FUMACA
	return 0
