extends RefCounted
class_name LuminosoDoBar

## Fatia 505: o letreiro de neon na janela do bar, comprado
## por R$373: cada venda de óleo com o brilho do neon na rua
## rende +R$11 da gorjeta do freguês que entra só pela luz.

const PRECO_LUMINOSO := 373
const GORJETA_LUMINOSO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_LUMINOSO):
		return false
	comprado = true
	return true

static func gorjeta_luminoso() -> int:
	if comprado:
		return GORJETA_LUMINOSO
	return 0
