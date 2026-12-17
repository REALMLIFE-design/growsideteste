extends RefCounted
class_name HolofoteDoEventos

## Fatia 732: cada evento rende +R$11
## o holofote que riscava o ceu chamando a rua inteira

const PRECO_HOLOFOTE := 1054
const GORJETA_HOLOFOTE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_HOLOFOTE):
		return false
	comprada = true
	return true

static func gorjeta_holofote() -> int:
	if comprada:
		return GORJETA_HOLOFOTE
	return 0
