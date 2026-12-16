extends RefCounted
class_name CapaDoBoletim

## Fatia 673: cada visita rende +R$11
## a capa que escondia a nota da mae

const PRECO_CAPA := 877
const GORJETA_CAPA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPA):
		return false
	comprada = true
	return true

static func gorjeta_capa() -> int:
	if comprada:
		return GORJETA_CAPA
	return 0
