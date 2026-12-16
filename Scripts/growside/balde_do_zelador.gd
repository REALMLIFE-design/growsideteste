extends RefCounted
class_name BaldeDoZelador

## Fatia 565: o balde de plástico reforçado que
## não deixa a água vazar na ronda, comprado por
## R$553: cada ronda rende +R$11 da gorjeta do
## corredor que ficou seco e brilhando.

const PRECO_BALDE := 553
const GORJETA_BALDE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALDE):
		return false
	comprada = true
	return true

static func gorjeta_balde() -> int:
	if comprada:
		return GORJETA_BALDE
	return 0
