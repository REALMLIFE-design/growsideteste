class_name GloboDoQuintal
extends RefCounted

## Fatia 2236: globo de festa pendurado no quintal e cada visita rendia prata

const PRECO_GLOBO := 5557
const GORJETA_GLOBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GLOBO)
	comprada = true

static func gorjeta_globo() -> int:
	return GORJETA_GLOBO if comprada else 0
