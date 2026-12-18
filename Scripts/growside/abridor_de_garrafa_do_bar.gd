class_name AbridorDeGarrafaDoBar
extends RefCounted

## Fatia 1653: o abridor de garrafa do bar pendurava na corda do balcão e o fregues que estalava a tampa no abridor pedia a primeira gelada da roda e cada visita rendia prata

const PRECO_abridor := 3808
const GORJETA_abridor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abridor)
	comprada = true

static func gorjeta_abridor() -> int:
	return GORJETA_abridor if comprada else 0
