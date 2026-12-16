extends RefCounted
class_name NeonDoPonto

## Fatia 631: o neon que piscava
## sozinho de madrugada, comprado
## por R$751: cada visita rende +R$11
## da esquina que ninguem
## esquece.

const PRECO_NEON := 751
const GORJETA_NEON := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_NEON):
		return false
	comprada = true
	return true

static func gorjeta_neon() -> int:
	if comprada:
		return GORJETA_NEON
	return 0
