extends RefCounted
class_name PipoqueiraDoEvento

## Fatia 370: a pipoqueira de panela de tampa de vidro que a vó
## empresta pro Levi, comprada no celular por R$250: no fim de cada
## evento a tia vende o saquinho quente e rende a gorjeta da pipoca.

const PRECO_PIPOQUEIRA := 250
const GORJETA_SACO_QUENTE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PIPOQUEIRA):
		return false
	comprada = true
	return true

static func saquinho_quente() -> int:
	if comprada:
		return GORJETA_SACO_QUENTE
	return 0
