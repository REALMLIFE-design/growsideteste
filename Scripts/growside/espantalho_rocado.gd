extends RefCounted
class_name EspantalhoDoRoçado

## Fatia 452: o espantalho de camisa xadrez no meio do roçado,
## comprado no celular por R$247: cuidador trabalhando com o morro
## de olho rende +1 de brisa extra por ciclo de cuidado.

const PRECO_ESPANTALHO := 247
const BRISA_POR_CICLO := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPANTALHO):
		return false
	comprada = true
	return true

static func brisa_espantalho() -> int:
	if comprada:
		return BRISA_POR_CICLO
	return 0
