extends RefCounted
class_name PinturaDaPlaca

## Fatia 597: a tinta azul recentemente aplicada
## na placa da frente, comprada por R$649: cada
## visita rende +R$11 do fregues que
## reconheceu a loja pela cor nova.

const PRECO_PINTURA := 649
const GORJETA_PINTURA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PINTURA):
		return false
	comprada = true
	return true

static func gorjeta_pintura() -> int:
	if comprada:
		return GORJETA_PINTURA
	return 0
