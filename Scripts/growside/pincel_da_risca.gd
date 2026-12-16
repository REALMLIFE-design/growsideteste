extends RefCounted
class_name PincelDaRisca

## Fatia 512: o pincel de cerda dura que refaz a risca
## branca do fundo da placa de brisa, comprado por R$394:
## cada placa encontrada com a letra repintada rende +R$11
## da gorjeta do recado legível de longe.

const PRECO_PINCEL := 394
const GORJETA_PINCEL := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PINCEL):
		return false
	comprado = true
	return true

static func gorjeta_pincel() -> int:
	if comprado:
		return GORJETA_PINCEL
	return 0
