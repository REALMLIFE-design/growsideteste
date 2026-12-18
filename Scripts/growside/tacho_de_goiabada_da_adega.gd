class_name TachoDeGoiabadaDaAdega
extends RefCounted

## Fatia 2110: o tacho de goiabada da adega cozinhou a sobremesa da casa com a panela escurinha de sempre e o fregues que provou a colher do tacho de goiabada da adega e cada visita rendia prata

const PRECO_TACHOGOIABADA := 5179
const GORJETA_TACHOGOIABADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TACHOGOIABADA)
	comprada = true

static func gorjeta_tachogoiabada() -> int:
	return GORJETA_TACHOGOIABADA if comprada else 0
