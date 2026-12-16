extends RefCounted
class_name TinteiroDoBoletim

## Fatia 699: cada visita rende +R$11
## o tinteiro que firmava a assinatura no fim da página

const PRECO_TINTEIRO := 955
const GORJETA_TINTEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TINTEIRO):
		return false
	comprada = true
	return true

static func gorjeta_tinteiro() -> int:
	if comprada:
		return GORJETA_TINTEIRO
	return 0
