extends RefCounted
class_name RolinhoDaRifa

## Fatia 825: cada visita rende +R$11
## o rolinho de papel onde a dona anotava os numeros da rifa a lapis

const PRECO_ROLINHO := 1333
const GORJETA_ROLINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ROLINHO):
		return false
	comprada = true
	return true

static func gorjeta_rolinho() -> int:
	if comprada:
		return GORJETA_ROLINHO
	return 0
