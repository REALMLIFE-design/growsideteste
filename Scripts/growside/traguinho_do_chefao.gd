extends RefCounted
class_name TraguinhoDoChefao

## Fatia 839: cada visita rende +R$11
## o traguinho que o chefao tomava de brinde depois de fechar o negocio

const PRECO_TRAGUINHO := 1375
const GORJETA_TRAGUINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TRAGUINHO):
		return false
	comprada = true
	return true

static func gorjeta_traguinho() -> int:
	if comprada:
		return GORJETA_TRAGUINHO
	return 0
