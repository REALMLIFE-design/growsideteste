class_name RolinhoDaCuiaDoAdego
extends RefCounted

## Fatia 3195: rolinho de pano que calca a cuia torta na tabua do balcao

const PRECO_ROLINHOCUIA := 8434
const GORJETA_ROLINHOCUIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLINHOCUIA)
	comprada = true

static func gorjeta_rolinhocuia() -> int:
	return GORJETA_ROLINHOCUIA if comprada else 0
