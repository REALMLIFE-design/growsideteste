extends RefCounted
class_name CestaDoCuidador

## Fatia 478: a cesta de vime pendurada na cintura do cuidador,
## comprada por R$314: cada ciclo do roçado com a cesta
## rende +1 de brisa colhida sem derrubar nada.

const PRECO_CESTA := 314
const BRISA_CESTA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CESTA):
		return false
	comprada = true
	return true

static func brisa_cesta() -> int:
	if comprada:
		return BRISA_CESTA
	return 0
