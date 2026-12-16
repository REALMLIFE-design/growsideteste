extends RefCounted
class_name CartolaDoChefao

## Fatia 799: cada visita rende +R$11
## a cartola que o chefe tirava do cabecote quando chegava gente grande

const PRECO_CARTOLA := 1255
const GORJETA_CARTOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTOLA):
		return false
	comprada = true
	return true

static func gorjeta_cartola() -> int:
	if comprada:
		return GORJETA_CARTOLA
	return 0
