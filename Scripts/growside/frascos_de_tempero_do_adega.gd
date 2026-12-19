class_name FrascosDeTemperoDoAdega
extends RefCounted

## Fatia 3483: Frascos de tempero, os frascos de tempero na adega guardavam o tempero da casa e perfumavam o jantar.

const PRECO_TEMPERO := 9146
const GORJETA_TEMPERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPERO)
	comprada = true

static func gorjeta_tempero() -> int:
	return GORJETA_TEMPERO if comprada else 0
