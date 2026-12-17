extends RefCounted
class_name CosteletaDaSorte

## Fatia 822: cada visita rende +R$11
## a costeleta que o açougueiro guardava pro freguizinho da sorte

const PRECO_COSTELETA := 1324
const GORJETA_COSTELETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COSTELETA):
		return false
	comprada = true
	return true

static func gorjeta_costeleta() -> int:
	if comprada:
		return GORJETA_COSTELETA
	return 0
