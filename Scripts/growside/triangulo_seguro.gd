extends RefCounted
class_name TrianguloDoSeguro

## Fatia 664: cada visita rende +R$11
## o triangulo que avisava antes do risco

const PRECO_TRIANGULO := 850
const GORJETA_TRIANGULO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TRIANGULO):
		return false
	comprada = true
	return true

static func gorjeta_triangulo() -> int:
	if comprada:
		return GORJETA_TRIANGULO
	return 0
