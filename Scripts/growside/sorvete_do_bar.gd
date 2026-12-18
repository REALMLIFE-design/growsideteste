class_name SorveteDoBar
extends RefCounted

## Fatia 1853: o sorvete do bar ficava no freezer da porta com gosto de coco e o fregues que pedia o sorvete do bar sempre dividia a casquinha com o vizinho e cada visita rendia prata

const PRECO_sorvete := 4408
const GORJETA_sorvete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sorvete)
	comprada = true

static func gorjeta_sorvete() -> int:
	return GORJETA_sorvete if comprada else 0
