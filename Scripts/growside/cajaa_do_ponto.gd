extends RefCounted
class_name CajaaDoPonto

## Fatia 879: cada visita rende +R$11
## o cajá que a vendedora oferecia na fila do ponto

const PRECO_CAJAA := 1495
const GORJETA_CAJAA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAJAA):
		return false
	comprada = true
	return true

static func gorjeta_cajaa() -> int:
	if comprada:
		return GORJETA_CAJAA
	return 0
