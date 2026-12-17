extends RefCounted
class_name LuminariaDoEvento

## Fatia 560: a luminaria de papel que ilumina a
## saida do evento com luz quente, comprada por
## R$538: cada saida de evento rende +R$11 da
## gorjeta da despedida bem iluminada.

const PRECO_LUMINARIA := 538
const GORJETA_LUMINARIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUMINARIA):
		return false
	comprada = true
	return true

static func gorjeta_luminaria() -> int:
	if comprada:
		return GORJETA_LUMINARIA
	return 0
