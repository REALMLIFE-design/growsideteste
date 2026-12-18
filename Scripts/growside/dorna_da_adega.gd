class_name DornaDaAdega
extends RefCounted

## Fatia 1555: a dorna de carvalho da adega curtia o vinagre da casa e o fregues que levava o vinagre da dorna voltava com a salada do almoço e cada visita rendia prata

const PRECO_dorna := 3514
const GORJETA_dorna := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dorna)
	comprada = true

static func gorjeta_dorna() -> int:
	return GORJETA_dorna if comprada else 0
