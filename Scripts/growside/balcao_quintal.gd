extends RefCounted
class_name BalcaoDoQuintal

## Fatia 684: cada visita rende +R$11
## o balcao onde o cafe ficava de graca

const PRECO_BALCAO := 910
const GORJETA_BALCAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALCAO):
		return false
	comprada = true
	return true

static func gorjeta_balcao() -> int:
	if comprada:
		return GORJETA_BALCAO
	return 0
