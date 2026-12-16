extends RefCounted
class_name CoquinhoDoVip

## Fatia 810: cada visita rende +R$11
## o coquinho gelado que o vip bebia no sofá

const PRECO_COQUINHO := 1288
const GORJETA_COQUINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COQUINHO):
		return false
	comprada = true
	return true

static func gorjeta_coquinho() -> int:
	if comprada:
		return GORJETA_COQUINHO
	return 0
