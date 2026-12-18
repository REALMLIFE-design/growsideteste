class_name BocaDaAdega
extends RefCounted

## Fatia 1650: a boca da adega abria o barril da cerveja chopp do fim de semana e o fregues que via a boca do barril aberta pedia o chope da casa e cada visita rendia prata

const PRECO_boca := 3799
const GORJETA_boca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_boca)
	comprada = true

static func gorjeta_boca() -> int:
	return GORJETA_boca if comprada else 0
