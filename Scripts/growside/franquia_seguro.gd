extends RefCounted
class_name FranquiaDoSeguro

## Fatia 755: cada visita rende +R$11
## a franquia que zerava quando o motorista era do bom

const PRECO_FRANQUIA := 1123
const GORJETA_FRANQUIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FRANQUIA):
		return false
	comprada = true
	return true

static func gorjeta_franquia() -> int:
	if comprada:
		return GORJETA_FRANQUIA
	return 0
