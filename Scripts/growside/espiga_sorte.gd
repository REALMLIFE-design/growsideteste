extends RefCounted
class_name EspigaDaSorte

## Fatia 769: cada visita rende +R$11
## a espiga de milho que o vizinho deu de presente e virou amuleto

const PRECO_ESPIGA := 1165
const GORJETA_ESPIGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPIGA):
		return false
	comprada = true
	return true

static func gorjeta_espiga() -> int:
	if comprada:
		return GORJETA_ESPIGA
	return 0
