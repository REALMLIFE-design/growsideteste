extends RefCounted
class_name PatuDaSorte

## Fatia 639: o patua que a vovo
## cosia na barra da bermuda, comprado
## por R$775: cada visita rende +R$11
## do acerto que ninguem
## explica como.

const PRECO_PATU := 775
const GORJETA_PATU := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PATU):
		return false
	comprada = true
	return true

static func gorjeta_patu() -> int:
	if comprada:
		return GORJETA_PATU
	return 0
