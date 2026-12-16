extends RefCounted
class_name PalitoDoBar

## Fatia 427: o potinho de palitos que o Pixote deixou no balcão,
## comprado no celular por R$210: cada venda de óleo rende +R$8 de
## gorjeta do freguês que fica ruminando a conversa no palitinho.

const PRECO_PALITO := 210
const GORJETA_PALITO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALITO):
		return false
	comprada = true
	return true

static func gorjeta_palito() -> int:
	if comprada:
		return GORJETA_PALITO
	return 0
