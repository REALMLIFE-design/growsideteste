extends RefCounted
class_name LicorDaAdega

## Fatia 791: cada visita rende +R$11
## o licor caseiro que a vovinha deixava descansando no fundo da adega

const PRECO_LICOR := 1231
const GORJETA_LICOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LICOR):
		return false
	comprada = true
	return true

static func gorjeta_licor() -> int:
	if comprada:
		return GORJETA_LICOR
	return 0
