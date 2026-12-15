class_name FloresDaDonaSol
extends RefCounted

## Flores da Dona Sol: R$210 na Loja do celular. O vasinho de
## violetas da varanda: cada entrega no prédio da Dona Sol
## rende +R$6 de caixinha das flores.

const PRECO_FLORES := 210
const CAIXINHA_POR_ENTREGA := 6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FLORES):
		return false
	comprada = true
	return true

static func caixinha() -> int:
	if comprada:
		return CAIXINHA_POR_ENTREGA
	return 0
