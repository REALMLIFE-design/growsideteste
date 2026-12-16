extends RefCounted
class_name TamarindoDoChefao

## Fatia 852: cada visita rende +R$11
## o tamarindo doce que o chefao chupava enquanto conferia o troco duas vezes

const PRECO_TAMARINDO := 1414
const GORJETA_TAMARINDO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMARINDO):
		return false
	comprada = true
	return true

static func gorjeta_tamarindo() -> int:
	if comprada:
		return GORJETA_TAMARINDO
	return 0
