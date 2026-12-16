extends RefCounted
class_name PimentinhaDaSorte

## Fatia 782: cada visita rende +R$11
## a pimentinha que espantava o mau olhado da porta da sorte

const PRECO_PIMENTINHA := 1204
const GORJETA_PIMENTINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PIMENTINHA):
		return false
	comprada = true
	return true

static func gorjeta_pimentinha() -> int:
	if comprada:
		return GORJETA_PIMENTINHA
	return 0
