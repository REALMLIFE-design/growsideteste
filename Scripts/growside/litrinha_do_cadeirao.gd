extends RefCounted
class_name LitrinhaDoCadeirao

## Fatia 849: cada visita rende +R$11
## a litrinha de refresco que o cadeirao do vip tomava antes de atender o proximo fregues

const PRECO_LITRINHA := 1405
const GORJETA_LITRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LITRINHA):
		return false
	comprada = true
	return true

static func gorjeta_litrinha() -> int:
	if comprada:
		return GORJETA_LITRINHA
	return 0
