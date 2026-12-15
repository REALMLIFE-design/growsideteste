extends RefCounted
class_name VentiladorDoQuintal

## Ventilador do quintal: R$220 na Loja do celular. Planta que
## respira planta que cresce — o ventilador de pé gira o ar quente
## pra fora do trailer e a flor rende +1 brisa em cada colheita.
## Empilha com a estufa e com o adubo do Peixeiro.

const PRECO_VENTILADOR := 220
const BRISA_EXTRA := 1

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_VENTILADOR):
		return false
	comprado = true
	return true

static func brisa_extra() -> int:
	if comprado:
		return BRISA_EXTRA
	return 0
