extends RefCounted
class_name AbotoaduraDoChefao

## Fatia 773: cada visita rende +R$11
## a abotoadura de prata que fechava a manga do terno de quem manda

const PRECO_ABOTOADURA := 1177
const GORJETA_ABOTOADURA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ABOTOADURA):
		return false
	comprada = true
	return true

static func gorjeta_abotoadura() -> int:
	if comprada:
		return GORJETA_ABOTOADURA
	return 0
