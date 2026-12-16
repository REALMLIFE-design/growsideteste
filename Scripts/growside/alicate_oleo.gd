extends RefCounted
class_name AlicateDoOleo

## Fatia 702: cada visita rende +R$11
## o alicate que apertava o que ninguem conseguia

const PRECO_ALICATE := 964
const GORJETA_ALICATE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALICATE):
		return false
	comprada = true
	return true

static func gorjeta_alicate() -> int:
	if comprada:
		return GORJETA_ALICATE
	return 0
