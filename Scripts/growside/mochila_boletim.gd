extends RefCounted
class_name MochilaDoBoletim

## Fatia 686: cada visita rende +R$11
## a mochila que carregava o ano inteiro

const PRECO_MOCHILA := 916
const GORJETA_MOCHILA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOCHILA):
		return false
	comprada = true
	return true

static func gorjeta_mochila() -> int:
	if comprada:
		return GORJETA_MOCHILA
	return 0
