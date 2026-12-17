extends RefCounted
class_name JuntaDoOleo

## Fatia 715: cada visita rende +R$11
## a junta que segurava o oleo no lugar dele

const PRECO_JUNTA := 1003
const GORJETA_JUNTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JUNTA):
		return false
	comprada = true
	return true

static func gorjeta_junta() -> int:
	if comprada:
		return GORJETA_JUNTA
	return 0
