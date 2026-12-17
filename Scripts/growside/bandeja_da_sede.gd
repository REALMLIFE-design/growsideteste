extends RefCounted
class_name BandejaDaSede

## Fatia 531: a bandeja de plastico onde o cafe e a água
## vao juntos, comprada por R$451: cada rodada de servir
## rende +R$11 da gorjeta do pedido completo na bandeja.

const PRECO_BANDEJA := 451
const GORJETA_BANDEJA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEJA):
		return false
	comprada = true
	return true

static func gorjeta_bandeja() -> int:
	if comprada:
		return GORJETA_BANDEJA
	return 0
