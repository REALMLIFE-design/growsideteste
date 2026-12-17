extends RefCounted
class_name VentiladorDaGaragem

## Fatia 535: o ventilador de pé velho que gira na esquina
## da garagem, comprado por R$463: cada som instalado rende
## +R$11 da gorjeta do cliente que esperou no frescor.

const PRECO_VENTILADOR := 463
const GORJETA_VENTILADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VENTILADOR):
		return false
	comprada = true
	return true

static func gorjeta_ventilador() -> int:
	if comprada:
		return GORJETA_VENTILADOR
	return 0
