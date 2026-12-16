extends RefCounted
class_name FitaDeEmbalagem

## Fatia 397: a fita de embalagem que fecha o fardo do lote bonito,
## comprada no celular por R$260: fardo bem embalado rende a gorjeta
## da fita a cada lote vendido no atacado.

const PRECO_FITA := 260
const GORJETA_FITA := 14

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func gorjeta_fita() -> int:
	if comprada:
		return GORJETA_FITA
	return 0
