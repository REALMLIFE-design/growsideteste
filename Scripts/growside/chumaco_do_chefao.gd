extends RefCounted
class_name ChumacoDoChefao

## Fatia 813: cada visita rende +R$11
## o chumaco de notas que o chefao soltava por conta

const PRECO_CHUMACO := 1297
const GORJETA_CHUMACO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHUMACO):
		return false
	comprada = true
	return true

static func gorjeta_chumaco() -> int:
	if comprada:
		return GORJETA_CHUMACO
	return 0
