class_name FonteDeAguaDaEsquina
extends RefCounted

## Fatia 1599: a fonte de água da esquina refrescava o copo do canteiro da tarde e a visita que bebia da fonte ficava mais tempo na roda e cada visita rendia prata

const PRECO_fonte := 3646
const GORJETA_fonte := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fonte)
	comprada = true

static func gorjeta_fonte() -> int:
	return GORJETA_fonte if comprada else 0
