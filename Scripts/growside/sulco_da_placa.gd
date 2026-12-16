extends RefCounted
class_name SulcoDaPlaca

## Fatia 805: cada visita rende +R$11
## o sulco gravado na placa que o sol nao apagava mais

const PRECO_SULCO := 1273
const GORJETA_SULCO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SULCO):
		return false
	comprada = true
	return true

static func gorjeta_sulco() -> int:
	if comprada:
		return GORJETA_SULCO
	return 0
