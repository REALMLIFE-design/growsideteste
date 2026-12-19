class_name MoringaDaAdega
extends RefCounted

## Fatia 2385: Moringa de barro cheia na adega e cada visita rendia prata

const PRECO_moringa := 6004
const GORJETA_moringa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moringa)
	comprada = true

static func gorjeta_moringa() -> int:
	return GORJETA_moringa if comprada else 0
