class_name FoiceDoPeDoQuintal
extends RefCounted

## Fatia 1991: a foice do pe do quintal roçava o mato da cerca com o fio amolado da pedra e a visita que ouviu a foice do pe do quintal sentiu o cheiro do mato cortado e cada visita rendia prata

const PRECO_FOICEPE := 4822
const GORJETA_FOICEPE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOICEPE)
	comprada = true

static func gorjeta_foicepe() -> int:
	return GORJETA_FOICEPE if comprada else 0
