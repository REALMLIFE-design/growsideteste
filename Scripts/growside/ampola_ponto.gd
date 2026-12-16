extends RefCounted
class_name AmpolaDoPonto

## Fatia 605: a ampola forte que troca
## a lampada fraquinha da esquina, comprada
## por R$673: cada visita rende +R$11
## do brilho que nao deixa
## ninguem passar reto.

const PRECO_AMPOLA := 673
const GORJETA_AMPOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AMPOLA):
		return false
	comprada = true
	return true

static func gorjeta_ampola() -> int:
	if comprada:
		return GORJETA_AMPOLA
	return 0
