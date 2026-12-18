class_name CarrinhoDeCocoDaEsquina
extends RefCounted

## Fatia 1974: o carrinho de coco da esquina tocava o sino do gelado na subida do largo e a molecada que corria atras do carrinho de coco da esquina juntava o troco da merenda e cada visita rendia prata

const PRECO_CARRINHOCOCO := 4771
const GORJETA_CARRINHOCOCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRINHOCOCO)
	comprada = true

static func gorjeta_carrinhococo() -> int:
	return GORJETA_CARRINHOCOCO if comprada else 0
