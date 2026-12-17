extends RefCounted
class_name BobinaDoCaixa

## Fatia 520: a bobina de papel termico que o seu Zé troca
## toda terca, comprada por R$418: cada compra do mercado com
## o cupom bobinado rende +R$11 da gorjeta do cupom redondinho.

const PRECO_BOBINA := 418
const GORJETA_BOBINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOBINA):
		return false
	comprada = true
	return true

static func gorjeta_bobina() -> int:
	if comprada:
		return GORJETA_BOBINA
	return 0
