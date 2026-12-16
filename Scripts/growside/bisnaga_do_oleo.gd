extends RefCounted
class_name BisnagaDoOleo

## Fatia 806: cada visita rende +R$11
## a bisnaga de graxa que o mecanico espremia no dente da engrenagem

const PRECO_BISNAGA := 1276
const GORJETA_BISNAGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BISNAGA):
		return false
	comprada = true
	return true

static func gorjeta_bisnaga() -> int:
	if comprada:
		return GORJETA_BISNAGA
	return 0
