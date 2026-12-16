extends RefCounted
class_name LupaDaClausula

## Fatia 525: a lupa de aro de latão que lê a letra miúda das
## cláusulas, comprada por R$433: cada acordo assinado com a
## cláusula conferida na lupa rende +R$11 da gorjeta da letra
## pequena decifrada.

const PRECO_LUPA := 433
const GORJETA_LUPA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUPA):
		return false
	comprada = true
	return true

static func gorjeta_lupa() -> int:
	if comprada:
		return GORJETA_LUPA
	return 0
