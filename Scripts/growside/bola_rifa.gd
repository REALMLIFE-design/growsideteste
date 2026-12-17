extends RefCounted
class_name BolaDaRifa

## Fatia 655: cada visita rende +R$11
## a bolinha que decidia a semana

const PRECO_BOLA := 823
const GORJETA_BOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLA):
		return false
	comprada = true
	return true

static func gorjeta_bola() -> int:
	if comprada:
		return GORJETA_BOLA
	return 0
