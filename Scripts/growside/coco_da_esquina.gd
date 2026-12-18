class_name CocoDaEsquina
extends RefCounted

## Fatia 1804: o coco da esquina gelava no carrinho de gelo da praça e a criança que tomava o coco da esquina ficava vendo o sol se pôr no poste e cada visita rendia prata

const PRECO_coco := 4261
const GORJETA_coco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coco)
	comprada = true

static func gorjeta_coco() -> int:
	return GORJETA_coco if comprada else 0
