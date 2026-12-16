extends RefCounted
class_name PescariaDoEventos

## Fatia 837: cada visita rende +R$11
## a pescaria da banquinha onde todo peixinho de papel dava um premio da vovo

const PRECO_PESCARIA := 1369
const GORJETA_PESCARIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PESCARIA):
		return false
	comprada = true
	return true

static func gorjeta_pescaria() -> int:
	if comprada:
		return GORJETA_PESCARIA
	return 0
