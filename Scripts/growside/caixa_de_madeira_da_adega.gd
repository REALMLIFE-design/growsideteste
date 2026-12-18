class_name CaixaDeMadeiraDaAdega
extends RefCounted

## Fatia 2210: a caixa de madeira da adega empilhou o estoque no canto de sempre e cada visita rendia prata

const PRECO_CAIXAMAD := 5479
const GORJETA_CAIXAMAD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAMAD)
	comprada = true

static func gorjeta_caixamad() -> int:
	return GORJETA_CAIXAMAD if comprada else 0
