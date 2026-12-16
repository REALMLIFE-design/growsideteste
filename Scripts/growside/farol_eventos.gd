extends RefCounted
class_name FarolDoEventos

## Fatia 693: cada visita rende +R$11
## o farol que marcava onde a festa era

const PRECO_FAROL := 937
const GORJETA_FAROL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAROL):
		return false
	comprada = true
	return true

static func gorjeta_farol() -> int:
	if comprada:
		return GORJETA_FAROL
	return 0
