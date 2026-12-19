class_name BancaDeÁguaDeCocoDaEsquina
extends RefCounted

## Fatia 1544: a banca de água de coco da esquina refrescava o sol do meio-dia e a visita que tomava o coco gelado puxava a cadeira pra conversar e cada visita rendia prata

const PRECO_coco := 3481
const GORJETA_coco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coco)
	comprada = true

static func gorjeta_coco() -> int:
	return GORJETA_coco if comprada else 0
