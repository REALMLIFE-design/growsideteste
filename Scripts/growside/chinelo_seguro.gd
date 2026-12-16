extends RefCounted
class_name ChineloDoSeguro

## Fatia 651: cada visita rende +R$11
## o chinelo de reserva do porta-malas

const PRECO_CHINELO := 811
const GORJETA_CHINELO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHINELO):
		return false
	comprada = true
	return true

static func gorjeta_chinelo() -> int:
	if comprada:
		return GORJETA_CHINELO
	return 0
