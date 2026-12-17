extends RefCounted
class_name SamburaDoSeguro

## Fatia 860: cada visita rende +R$11
## a lancheira que o sambura segurava na saída da seguradora

const PRECO_SAMBURA := 1438
const GORJETA_SAMBURA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SAMBURA):
		return false
	comprada = true
	return true

static func gorjeta_sambura() -> int:
	if comprada:
		return GORJETA_SAMBURA
	return 0
