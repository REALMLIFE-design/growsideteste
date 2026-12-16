extends RefCounted
class_name MochilaDaApolice

## Fatia 510: a mochila de lona que o despachante leva
## nas costas com a papelada dentro, comprada por R$388:
## cada indenização paga com a papelada inteira na mochila
## rende +R$11 da caixinha do despachante que não perdeu
## folha nenhuma.

const PRECO_MOCHILA := 388
const GORJETA_MOCHILA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_MOCHILA):
		return false
	comprado = true
	return true

static func gorjeta_mochila() -> int:
	if comprado:
		return GORJETA_MOCHILA
	return 0
