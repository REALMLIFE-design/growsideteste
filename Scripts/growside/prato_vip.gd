extends RefCounted
class_name PratoDoVip

## Fatia 679: cada visita rende +R$11
## o prato que chegava sem ninguem pedir

const PRECO_PRATO := 895
const GORJETA_PRATO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRATO):
		return false
	comprada = true
	return true

static func gorjeta_prato() -> int:
	if comprada:
		return GORJETA_PRATO
	return 0
