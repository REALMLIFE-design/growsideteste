extends RefCounted
class_name EstufaDoQuintal

## Fatia 606: a estufa de vidro que protege
## as mudas do frio da madrugada, comprada
## por R$676: cada visita rende +R$11
## da colheita que chega
## antes do tempo.

const PRECO_ESTUFA := 676
const GORJETA_ESTUFA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTUFA):
		return false
	comprada = true
	return true

static func gorjeta_estufa() -> int:
	if comprada:
		return GORJETA_ESTUFA
	return 0
