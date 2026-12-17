extends RefCounted
class_name GizDoBoletim

## Fatia 634: o giz que o professor
## sumia no bolso do colete, comprado
## por R$760: cada visita rende +R$11
## do quadro que ganha
## vida de novo.

const PRECO_GIZ := 760
const GORJETA_GIZ := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GIZ):
		return false
	comprada = true
	return true

static func gorjeta_giz() -> int:
	if comprada:
		return GORJETA_GIZ
	return 0
