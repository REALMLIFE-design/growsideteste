extends RefCounted
class_name MelanciaDoVip

## Fatia 875: cada visita rende +R$11
## a melancia gelada que o clube servia de cortesia para o vip

const PRECO_MELANCIA := 1483
const GORJETA_MELANCIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MELANCIA):
		return false
	comprada = true
	return true

static func gorjeta_melancia() -> int:
	if comprada:
		return GORJETA_MELANCIA
	return 0
