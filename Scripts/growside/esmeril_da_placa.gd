extends RefCounted
class_name EsmerilDaPlaca

## Fatia 792: cada visita rende +R$11
## o esmeril que deixava a placa brilhando igual espelho na banca

const PRECO_ESMERIL := 1234
const GORJETA_ESMERIL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESMERIL):
		return false
	comprada = true
	return true

static func gorjeta_esmeril() -> int:
	if comprada:
		return GORJETA_ESMERIL
	return 0
