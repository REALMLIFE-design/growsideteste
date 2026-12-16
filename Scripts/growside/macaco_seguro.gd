extends RefCounted
class_name MacacoDoSeguro

## Fatia 716: cada visita rende +R$11
## o macaco que erguia o carro quando o pneu dava o adeus

const PRECO_MACACO := 1006
const GORJETA_MACACO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MACACO):
		return false
	comprada = true
	return true

static func gorjeta_macaco() -> int:
	if comprada:
		return GORJETA_MACACO
	return 0
