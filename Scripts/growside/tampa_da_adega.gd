class_name TampaDaAdega
extends RefCounted

## Fatia 1665: a tampa da adega fechava o barril da dose da noite e o fregues que ouvia a tampa bater sabia que a rodada acabou por hoje e cada visita rendia prata

const PRECO_tampa := 3844
const GORJETA_tampa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampa)
	comprada = true

static func gorjeta_tampa() -> int:
	return GORJETA_tampa if comprada else 0
