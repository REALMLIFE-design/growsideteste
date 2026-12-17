extends RefCounted
class_name CarbonoDoAcordo

## Fatia 473: o papel carbono azul que o chefão usa pra
## tirar a via do contrato, comprado por R$301: cada
## acordo cumprido com a via guardada rende +R$11 da cópia certinha.

const PRECO_CARBONO := 301
const GORJETA_CARBONO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARBONO):
		return false
	comprada = true
	return true

static func gorjeta_carbono() -> int:
	if comprada:
		return GORJETA_CARBONO
	return 0
