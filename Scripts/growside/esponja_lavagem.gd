extends RefCounted
class_name EsponjaDaLavagem

## Fatia 404: a esponja amarela dupla face que o Nino usa no tanque da
## lavagem, comprada no celular por R$250: brilho de espuma rende a
## gorjeta da esponja a cada lavagem de grana.

const PRECO_ESPONJA := 250
const GORJETA_ESPONJA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPONJA):
		return false
	comprada = true
	return true

static func gorjeta_esponja() -> int:
	if comprada:
		return GORJETA_ESPONJA
	return 0
