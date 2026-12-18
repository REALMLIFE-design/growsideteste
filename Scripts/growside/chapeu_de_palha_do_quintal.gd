class_name ChapeuDePalhaDoQuintal
extends RefCounted

## Fatia 2326: chapeu de palha cortava o sol e cada visita rendia prata

const PRECO_CHAPEUPALH := 5827
const GORJETA_CHAPEUPALH := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEUPALH)
	comprada = true

static func gorjeta_chapeupalh() -> int:
	return GORJETA_CHAPEUPALH if comprada else 0
