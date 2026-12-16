extends RefCounted
class_name StepDoSeguro

## Fatia 677: cada visita rende +R$11
## o step que carregava a viagem inteira

const PRECO_STEP := 889
const GORJETA_STEP := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_STEP):
		return false
	comprada = true
	return true

static func gorjeta_step() -> int:
	if comprada:
		return GORJETA_STEP
	return 0
