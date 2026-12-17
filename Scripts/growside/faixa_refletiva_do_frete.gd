extends RefCounted
class_name FaixaRefletivaDoFrete

## Fatia 530: a faixa refletiva colada no baú que brilha no
## farol dos outros motoristas, comprada por R$448: cada entrega
## rende +R$11 da gorjeta da carga vista de longe.

const PRECO_FAIXA := 448
const GORJETA_FAIXA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAIXA):
		return false
	comprada = true
	return true

static func gorjeta_faixa() -> int:
	if comprada:
		return GORJETA_FAIXA
	return 0
