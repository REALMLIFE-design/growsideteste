class_name ChiqueirinhoDoQuintal
extends RefCounted

## Fatia 1481: o chiqueirinho no canto do quintal era a casa do porquinho da criação e a visita que dava o resto do prato no chiqueirinho ouvia o porco esfregando no cercado e cada visita rendia prata

const PRECO_chiqueirinho := 3292
const GORJETA_chiqueirinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chiqueirinho)
	comprada = true

static func gorjeta_chiqueirinho() -> int:
	return GORJETA_chiqueirinho if comprada else 0
