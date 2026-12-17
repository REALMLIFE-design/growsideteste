extends RefCounted
class_name LanternaDoSeguro

## Fatia 557: a lanterna que ilumina a sinistro
## na chuva da madrugada, comprada por R$529: cada
## apolice fechada rende +R$11 da gorjeta do
## cliente socorrido a tempo.

const PRECO_LANTERNA := 529
const GORJETA_LANTERNA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LANTERNA):
		return false
	comprada = true
	return true

static func gorjeta_lanterna() -> int:
	if comprada:
		return GORJETA_LANTERNA
	return 0
