extends RefCounted
class_name BengalaDoChefao

## Fatia 695: cada visita rende +R$11
## a bengala que media o passo do Comendador

const PRECO_BENGALA := 943
const GORJETA_BENGALA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BENGALA):
		return false
	comprada = true
	return true

static func gorjeta_bengala() -> int:
	if comprada:
		return GORJETA_BENGALA
	return 0
