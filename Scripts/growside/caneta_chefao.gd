class_name CanetaDoChefao
extends RefCounted

## Caneta do Chefão: R$270 na Loja do celular. A caneta dourada
## de assinar contrato: cada contrato cumprido rende +R$18 de
## bônus, porque papel bem assinado paga dobrado depois.

const PRECO_CANETA := 270
const BONUS_POR_CONTRATO := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANETA):
		return false
	comprada = true
	return true

static func bonus() -> int:
	if comprada:
		return BONUS_POR_CONTRATO
	return 0
