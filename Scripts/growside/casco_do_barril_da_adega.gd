class_name CascoDoBarrilDaAdega
extends RefCounted

## Fatia 2055: o casco do barril da adega guardou a lembrança da safra velha com as aduelas soltas de sempre e o fregues que ouviu a história do casco do barril da adega e cada visita rendia prata

const PRECO_CASCORRIL := 5014
const GORJETA_CASCORRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCORRIL)
	comprada = true

static func gorjeta_cascobarril() -> int:
	return GORJETA_CASCORRIL if comprada else 0
