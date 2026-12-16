extends RefCounted
class_name XerifeDaPlaca

## Fatia 884: cada visita rende +R$11
## a estrelinha de lata de xerife pregada na placa para proteger o comércio

const PRECO_XERIFE := 1510
const GORJETA_XERIFE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_XERIFE):
		return false
	comprada = true
	return true

static func gorjeta_xerife() -> int:
	if comprada:
		return GORJETA_XERIFE
	return 0
