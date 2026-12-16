extends RefCounted
class_name AmpulhetaDoBar

## Fatia 482: a ampulheta que fica no balcão marcando o tempo
## da cerveja gelada, comprada por R$318: cada óleo vendido
## no bar com a areia correndo rende +R$11 do tempo bem dado.

const PRECO_AMPULHETA := 318
const GORJETA_AMPULHETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AMPULHETA):
		return false
	comprada = true
	return true

static func gorjeta_tempo() -> int:
	if comprada:
		return GORJETA_AMPULHETA
	return 0
