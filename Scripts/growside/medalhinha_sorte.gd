extends RefCounted
class_name MedalhinhaDaSorte

## Fatia 743: cada visita rende +R$11
## a medalhinha que o craque beijava antes de apostar

const PRECO_MEDALHINHA := 1087
const GORJETA_MEDALHINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MEDALHINHA):
		return false
	comprada = true
	return true

static func gorjeta_medalhinha() -> int:
	if comprada:
		return GORJETA_MEDALHINHA
	return 0
