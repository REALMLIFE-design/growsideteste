extends RefCounted
class_name FitaGomada

## Fatia 537: a fita gomada marrom que fecha a caixa da
## encomenda inteirinha, comprada por R$469: cada entrega
## rende +R$11 da gorjeta do pacote que chegou sem abrir.

const PRECO_FITA := 469
const GORJETA_FITA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func gorjeta_fita() -> int:
	if comprada:
		return GORJETA_FITA
	return 0
