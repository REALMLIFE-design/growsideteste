extends RefCounted
class_name EtiquetinhaDoBoletim

## Fatia 803: cada visita rende +R$11
## a etiquetinha colada na via que ninguem mais confundia a conta

const PRECO_ETIQUETA := 1267
const GORJETA_ETIQUETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ETIQUETA):
		return false
	comprada = true
	return true

static func gorjeta_etiqueta() -> int:
	if comprada:
		return GORJETA_ETIQUETA
	return 0
