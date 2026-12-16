extends RefCounted
class_name LuvaDoChefao

## Fatia 460: a luva de camurça que o Comendador baiao
## presenteou pro menino, comprada por R$236: cada entrega
## do produto pro chefão rende +R$12 da luva firme.

const PRECO_LUVA := 236
const GORJETA_LUVA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func gorjeta_luva() -> int:
	if comprada:
		return GORJETA_LUVA
	return 0
