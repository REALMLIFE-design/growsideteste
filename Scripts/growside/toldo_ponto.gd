extends RefCounted
class_name ToldoDoPonto

## Fatia 644: cada visita rende +R$11
## o toldo que dava sombra na fila

const PRECO_TOLDO := 790
const GORJETA_TOLDO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOLDO):
		return false
	comprada = true
	return true

static func gorjeta_toldo() -> int:
	if comprada:
		return GORJETA_TOLDO
	return 0
