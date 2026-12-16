extends RefCounted
class_name PoltronaDoVip

## Fatia 705: cada visita rende +R$11
## a poltrona que emborcava a noite inteira no camarote

const PRECO_POLTRONA := 973
const GORJETA_POLTRONA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_POLTRONA):
		return false
	comprada = true
	return true

static func gorjeta_poltrona() -> int:
	if comprada:
		return GORJETA_POLTRONA
	return 0
