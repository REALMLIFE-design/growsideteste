extends RefCounted
class_name CharutoDoChefao

## Fatia 591: o charuto de fumo doce que
## solta anel de fumaça redondo, comprado
## por R$631: cada visita rende +R$11 do
## respeito da fumaça sorrindo.

const PRECO_CHARUTO := 631
const GORJETA_CHARUTO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHARUTO):
		return false
	comprada = true
	return true

static func gorjeta_charuto() -> int:
	if comprada:
		return GORJETA_CHARUTO
	return 0
