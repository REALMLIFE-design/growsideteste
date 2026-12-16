extends RefCounted
class_name SiriguelaDoToldo

## Fatia 850: cada visita rende +R$11
## a siriguela gelada que o toldo do eventos vendia no kilo durante a festa

const PRECO_SIRIGUELA := 1408
const GORJETA_SIRIGUELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SIRIGUELA):
		return false
	comprada = true
	return true

static func gorjeta_siriguela() -> int:
	if comprada:
		return GORJETA_SIRIGUELA
	return 0
