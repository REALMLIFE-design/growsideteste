class_name CuiaDoSaque
extends RefCounted

## Cuia do Saque: R$210 na Loja do celular. A cuia de tererê
## do Vô Célio: cada saque do cofre devolve +R$4 de troco da
## mesinha, porque fregues que bebe não volta de mão vazia.

const PRECO_CUIA := 210
const TROCO_POR_SAQUE := 4

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CUIA):
		return false
	comprada = true
	return true

static func troco() -> int:
	if comprada:
		return TROCO_POR_SAQUE
	return 0
