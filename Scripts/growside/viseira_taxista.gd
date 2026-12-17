class_name ViseiraDoTaxista
extends RefCounted

## Viseira do Taxista: R$240 na Loja do celular. A viseira verde
## do taxista: cada corrida de taxi rende +R$6 de gorjeta do
## passageiro que desce contente.

const PRECO_VISEIRA := 240
const GORJETA_POR_CORRIDA := 6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VISEIRA):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_POR_CORRIDA
	return 0
