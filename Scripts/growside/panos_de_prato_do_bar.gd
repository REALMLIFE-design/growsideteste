class_name PanosDePratoDoBar
extends RefCounted

## Fatia 3723: Panos de Prato do Bar, Os panos de prato do bar secavam as pecas apos a lavagem..

const PRECO_PRATOS := 9386
const GORJETA_PRATOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOS)
	comprada = true

static func gorjeta_pratos() -> int:
	return GORJETA_PRATOS if comprada else 0
