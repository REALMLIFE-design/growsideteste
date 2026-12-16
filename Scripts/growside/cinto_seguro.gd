extends RefCounted
class_name CintoDoSeguro

## Fatia 690: cada visita rende +R$11
## o cinto que estalava antes de qualquer susto

const PRECO_CINTO := 928
const GORJETA_CINTO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CINTO):
		return false
	comprada = true
	return true

static func gorjeta_cinto() -> int:
	if comprada:
		return GORJETA_CINTO
	return 0
