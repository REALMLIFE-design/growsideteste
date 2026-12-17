extends RefCounted
class_name FitaDaCatraca

## Fatia 405: a fita zebrada que marca a fileira da catraca do bonde,
## comprada no celular por R$250: fila organizada rende a gorjeta da
## fita a cada bico de cobrador aprovado.

const PRECO_FITA := 250
const GORJETA_FILA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func gorjeta_fila() -> int:
	if comprada:
		return GORJETA_FILA
	return 0
