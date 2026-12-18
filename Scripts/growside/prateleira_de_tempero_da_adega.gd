class_name PrateleiraDeTemperoDaAdega
extends RefCounted

## Fatia 1980: a prateleira de tempero da adega cheirava o alecrim do sache da feira e o fregues que catou na prateleira de tempero da adega levou o tempero do domingo pro fogao e cada visita rendia prata

const PRECO_PRATELEIRATEMPERO := 4789
const GORJETA_PRATELEIRATEMPERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRATEMPERO)
	comprada = true

static func gorjeta_prateleiratempero() -> int:
	return GORJETA_PRATELEIRATEMPERO if comprada else 0
