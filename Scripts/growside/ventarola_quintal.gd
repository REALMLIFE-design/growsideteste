extends RefCounted
class_name VentarolaDoQuintal

## Fatia 320: a ventarola de palha que o Nino prende no varal do
## quintal, comprada no celular por R$220: cada rega na muda rende
## a brisa fresca da brisa da tarde.

const PRECO_VENTAROLA := 220
const BRISA_POR_REGA := 2

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VENTAROLA):
		return false
	comprada = true
	return true

static func brisa_rega() -> int:
	if comprada:
		return BRISA_POR_REGA
	return 0
