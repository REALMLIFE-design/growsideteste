extends RefCounted
class_name TonelDaAdega

## Fatia 609: o tonel grande que guarda
## a provisao do mes inteiro, comprado
## por R$685: cada visita rende +R$11
## da coluna que nao deixa
## a casa secar.

const PRECO_TONEL := 685
const GORJETA_TONEL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TONEL):
		return false
	comprada = true
	return true

static func gorjeta_tonel() -> int:
	if comprada:
		return GORJETA_TONEL
	return 0
