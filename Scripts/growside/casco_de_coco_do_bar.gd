class_name CascoDeCocoDoBar
extends RefCounted

## Fatia 2323: casco de coco servia agua gelada e cada visita rendia prata

const PRECO_CASCOCOCO := 5818
const GORJETA_CASCOCOCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCOCOCO)
	comprada = true

static func gorjeta_cascococo() -> int:
	return GORJETA_CASCOCOCO if comprada else 0
