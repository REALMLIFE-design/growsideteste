extends RefCounted
class_name TorneirinhaDaAdega

## Fatia 831: cada visita rende +R$11
## a torneirinha de latão que servia o girao sem derramar uma gota

const PRECO_TORNEIRINHA := 1351
const GORJETA_TORNEIRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TORNEIRINHA):
		return false
	comprada = true
	return true

static func gorjeta_torneirinha() -> int:
	if comprada:
		return GORJETA_TORNEIRINHA
	return 0
