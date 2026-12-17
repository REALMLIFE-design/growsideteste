extends RefCounted
class_name LataDeTinta

## Fatia 488: a lata de tinta prata que dá brilho novo na placa
## de brisa, comprada por R$324: cada placa coletada com a
## tinta fresca rende +R$11 do brilho que atrapa o olho alheio.

const PRECO_LATA := 324
const GORJETA_LATA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LATA):
		return false
	comprada = true
	return true

static func gorjeta_brilho() -> int:
	if comprada:
		return GORJETA_LATA
	return 0
