extends RefCounted
class_name CotoneteDoVip

## Fatia 862: cada visita rende +R$11
## o cotonete que arrumava o brilho de quem entra na fila do vip

const PRECO_COTONETE := 1444
const GORJETA_COTONETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COTONETE):
		return false
	comprada = true
	return true

static func gorjeta_cotonete() -> int:
	if comprada:
		return GORJETA_COTONETE
	return 0
