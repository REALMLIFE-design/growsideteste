extends RefCounted
class_name PrensaDaRifa

## Fatia 629: a prensa que carimbava
## o papel na hora, comprada
## por R$745: cada visita rende +R$11
## do numero que saia
## autenticado.

const PRECO_PRENSA := 745
const GORJETA_PRENSA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRENSA):
		return false
	comprada = true
	return true

static func gorjeta_prensa() -> int:
	if comprada:
		return GORJETA_PRENSA
	return 0
