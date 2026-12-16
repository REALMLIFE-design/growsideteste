extends RefCounted
class_name LuvaDePlanta

## Fatia 450: a luva de jardinagem com dedo de látex, comprada no
## celular por R$233: arranhar o pé sem machucar o fruto rende
## +R$10 de gorjeta da colheita inteira.

const PRECO_LUVA := 233
const GORJETA_LUVA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func gorjeta_luva() -> int:
	if comprada:
		return GORJETA_LUVA
	return 0
