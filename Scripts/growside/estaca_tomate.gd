extends RefCounted
class_name EstacaDoTomate

## Fatia 403: a estaca de bambu que amarra o pé de tomate direitinho
## no quintal, comprada no celular por R$260: pé bem amparado rende a
## gorjeta da estaca a cada colheita.

const PRECO_ESTACA := 260
const GORJETA_ESTACA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTACA):
		return false
	comprada = true
	return true

static func gorjeta_estaca() -> int:
	if comprada:
		return GORJETA_ESTACA
	return 0
