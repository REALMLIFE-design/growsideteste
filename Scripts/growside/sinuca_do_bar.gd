extends RefCounted
class_name SinucaDoBar

## Fatia 321: a sinuca com a borracha gasta que o Pixote aluga no
## canto do bar, comprada no celular por R$240: cada venda de oleo
## rende a aposta da tacada dos fregueses.

const PRECO_SINUCA := 240
const APOSTA_POR_VENDA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SINUCA):
		return false
	comprada = true
	return true

static func aposta_tacada() -> int:
	if comprada:
		return APOSTA_POR_VENDA
	return 0
