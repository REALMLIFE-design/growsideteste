class_name LuvaDoCofre
extends RefCounted

## Luva do Cofre: R$240 na Loja do celular. A luva de feltro na
## mão do cofre: cada guardada de grana no cofre rende +R$5 de
## troquinho pro bolso.

const PRECO_LUVA := 240
const TROQUINHO_POR_GUARDADA := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func troquinho() -> int:
	if comprada:
		return TROQUINHO_POR_GUARDADA
	return 0
