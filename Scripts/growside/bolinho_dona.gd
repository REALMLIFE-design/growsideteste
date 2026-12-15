extends RefCounted
class_name BolinhoDaDona

## Fatia 347: a bandeja de bolinhos de chuva que o Nino leva junto
## da entrega da Dona Sol, comprada no celular por R$260: visita
## com bolinho quentinho rende a caixinha do quitute a cada
## entrega.

const PRECO_BOLINHO := 260
const CAIXINHA_POR_ENTREGA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLINHO):
		return false
	comprada = true
	return true

static func caixinha_quitute() -> int:
	if comprada:
		return CAIXINHA_POR_ENTREGA
	return 0
